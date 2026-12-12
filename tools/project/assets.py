"""Editable assets: the declaration, its resolution against the map, `check`.

The hand-written part of project.yaml may carry a top-level ``assets`` list.
Each entry names one region or a list of them (``region``) or every region of
a class (``class``), a ``kind``, a ``path`` template holding ``{name}``
(relative to the project root, extension fixed by the kind) and optional
``options``. The kinds:

* ``tiles`` (PNG) and ``tilemap`` (bin), from tools.converters.assets: the
  decoded bytes of a region whose stored bytes are in ``data/``. ``tiles`` may
  name a ``palette`` region and the word where its 16 colours start (a view
  only, never edited there);
* ``palette`` and ``sprites`` (asm), from tools.project.sources: source that
  main.asm includes in place of the region's bytes;
* ``mucom-song`` and ``mucom-effect`` (mml), from tools.sound.mucom68k_mml: text
  that compiles to the region's bytes;
* ``mucom-dac`` (wav), from tools.sound.mucom68k_dac: the samples of a bank, one
  file each (``{id}`` in the path). The region keeps its other files: the
  samples may be a part of a program.
"""
from __future__ import annotations

from dataclasses import dataclass, field
from pathlib import PurePosixPath

from tools.codecs import decode
from tools.common import ToolError, read_pcm_wav, write_wav
from tools.converters.assets import EXTENSIONS as FORM_EXTENSIONS
from tools.converters.assets import KINDS as FORM_KINDS
from tools.converters.assets import export_asset, import_asset

from .binaries import DATA, Binary, binaries, check_file_names
from .errors import ProjectError
from .facts import prove
from .project import regions_of
from .sources import KINDS as SOURCE_KINDS
from .sources import source_bytes, source_text
from .symbols import MAIN, expand_units, names_of

TEXT_KINDS = {"mucom-song": "song", "mucom-effect": "effect"}
BANK_KINDS = ("mucom-dac",)
BANK_OPTIONS = {"table": int, "count": int, "end": int, "banked": bool}    # of the bank itself
RATE_TOLERANCE = 0.01
KINDS = (*FORM_KINDS, *SOURCE_KINDS, *TEXT_KINDS, *BANK_KINDS)
EXTENSIONS = {**FORM_EXTENSIONS, **{kind: ".asm" for kind in SOURCE_KINDS},
              **{kind: ".mml" for kind in TEXT_KINDS},
              **{kind: ".wav" for kind in BANK_KINDS}}
NOT_EDITABLE = ("jumptable", "code", "vectors", "header")


def _mml():
    """The song and effect compiler, loaded only by projects that declare them."""
    from tools.sound import mucom68k_mml
    return mucom68k_mml


def _dac():
    from tools.sound import mucom68k_dac
    return mucom68k_dac


@dataclass
class Asset:
    name: str
    start: int
    end: int
    codec: str | None
    kind: str
    path: str
    options: dict = field(default_factory=dict)
    palette: tuple[int, int] | None = None      # (region start, word index)

    @property
    def is_source(self) -> bool:
        return self.kind in SOURCE_KINDS

    @property
    def is_bank(self) -> bool:
        return self.kind in BANK_KINDS

    @property
    def bank(self) -> dict:
        """The options that describe the bank to tools.sound.mucom68k_dac."""
        return {key: value for key, value in self.options.items() if key in BANK_OPTIONS}


@dataclass
class Layout:
    """Which file holds each region that is not code or a typed table."""

    binaries: list[Binary]
    forms: dict[int, Asset]         # region start -> its PNG or .bin
    sources: dict[int, Asset]       # region start -> its assembler source
    banks: dict[int, Asset]         # region start -> its samples, besides its other files
    proven: object

    def form_path(self, binary: Binary) -> str | None:
        """The editable file of a binary region, if it has one."""
        asset = self.forms.get(binary.start)
        if asset is not None:
            return asset.path
        return binary.decoded_path if binary.codec else None

    def edit_paths(self, binary: Binary) -> list[str]:
        """The files to edit for a region, as main.asm's comments name them."""
        bank = self.banks.get(binary.start)
        return [path for path in (self.form_path(binary),
                                  bank and bank.path.replace("{id}", "*")) if path]


def _label(index: int, entry) -> str:
    return f"assets[{index}]"


def _reserved(project) -> dict[str, str]:
    """Top folders of the project that assets may not use."""
    taken = {DATA: "the binary regions"}
    for key, what in (("main", "the sources"), ("output", "the build")):
        taken.setdefault(PurePosixPath(project.config["build"][key]).parts[0].lower(), what)
    for value in (project.config.get("evidence") or {}).values():
        if isinstance(value, str):
            taken.setdefault(PurePosixPath(value).parts[0].lower(), "the evidence")
    return taken


def _entry(index: int, entry, reserved: dict[str, str]) -> tuple[str, dict]:
    where = _label(index, entry)
    if not isinstance(entry, dict):
        raise ProjectError(f"{where}: expected a mapping")
    if ("region" in entry) == ("class" in entry):
        raise ProjectError(f"{where}: needs exactly one of region or class")
    kind = entry.get("kind")
    if kind not in KINDS:
        raise ProjectError(f"{where}: kind {kind!r} is not one of {', '.join(KINDS)}")
    path = entry.get("path")
    if not isinstance(path, str) or "{name}" not in path:
        raise ProjectError(f"{where}: path must be a string containing {{name}}")
    posix = PurePosixPath(path.replace("\\", "/"))
    if posix.is_absolute() or ".." in posix.parts:
        raise ProjectError(f"{where}: path must stay inside the project folder")
    if len(posix.parts) < 2:
        raise ProjectError(f"{where}: path needs a folder of its own")
    if posix.parts[0].lower() in reserved:
        raise ProjectError(f"{where}: {posix.parts[0]}/ holds {reserved[posix.parts[0].lower()]}; "
                           f"use another folder")
    if posix.suffix.lower() != EXTENSIONS[kind]:
        raise ProjectError(f"{where}: a {kind} asset path must end in {EXTENSIONS[kind]}")
    options = entry.get("options", {})
    if not isinstance(options, dict):
        raise ProjectError(f"{where}: options must be a mapping")
    if ("{id}" in path) != (kind in BANK_KINDS):
        raise ProjectError(f"{where}: {{id}} in the path is for the kinds with one file a "
                           f"sample ({', '.join(BANK_KINDS)}), which need it")
    if kind in BANK_KINDS:
        allowed = {**BANK_OPTIONS, "first": int}
        for key, value in options.items():
            if key not in allowed:
                raise ProjectError(f"{where}: unknown option {key!r}; a {kind} takes "
                                   f"{', '.join(allowed)}")
            if type(value) is not allowed[key]:
                raise ProjectError(f"{where}: option {key} must be {allowed[key].__name__}")
        if "count" not in options:
            raise ProjectError(f"{where}: a {kind} needs the option count (entries of its table)")
    palette = entry.get("palette")
    if palette is not None:
        if kind != "tiles":
            raise ProjectError(f"{where}: only tiles take a palette")
        if (not isinstance(palette, dict) or not isinstance(palette.get("region"), str)
                or not isinstance(palette.get("word", 0), int)
                or isinstance(palette.get("word", 0), bool)):
            raise ProjectError(f"{where}: palette needs region and an integer word")
    return where, entry


def _label_of(region: dict, names: dict[int, str]) -> str | None:
    return names.get(region["start"], region.get("name"))


def _refuse(where: str, region: dict, name: str, names: dict[int, str],
            units: dict[int, dict]) -> None:
    if region["class"] in NOT_EDITABLE:
        raise ProjectError(f"{where}: {name} is a {region['class']} region, not an asset")
    unit = units.get(region["start"])
    if unit is not None and unit["class"] != "code" and unit["unit"] != MAIN:
        raise ProjectError(f"{where}: {name} would have a second owner: it is your "
                           f"{unit['class']} unit {unit['unit']}")
    inside = sorted(a for a in names if region["start"] < a < region["end"])
    if inside:
        raise ProjectError(f"{where}: {name} holds the name {names[inside[0]]} at "
                           f"{inside[0]:06X} inside it")


def resolve_assets(project, data: bytes, names: dict[int, str],
                   regions: list[dict]) -> list[Asset]:
    entries = project.config.get("assets") or []
    if not isinstance(entries, list):
        raise ProjectError("assets: expected a list")
    by_name = {}
    for region in regions:
        label = _label_of(region, names)
        if label is not None:
            by_name[label] = region
    classes = {region["class"] for region in regions}
    explicit: dict[int, tuple[str, dict]] = {}
    default: dict[str, tuple[str, dict]] = {}
    reserved = _reserved(project)
    for index, raw in enumerate(entries):
        where, entry = _entry(index, raw, reserved)
        if "region" in entry:
            listed = entry["region"]
            for wanted in listed if isinstance(listed, list) else [listed]:
                region = by_name.get(wanted) if isinstance(wanted, str) else None
                if region is None:
                    raise ProjectError(f"{where}: unknown region {wanted!r}")
                if region["start"] in explicit:
                    raise ProjectError(f"{where}: region {wanted} already has an asset "
                                       f"({explicit[region['start']][0]})")
                explicit[region["start"]] = (where, entry)
        else:
            cls = entry["class"]
            if cls not in classes:
                raise ProjectError(f"{where}: unknown class {cls!r}")
            if cls in default:
                raise ProjectError(f"{where}: class {cls} already has a default "
                                   f"({default[cls][0]})")
            default[cls] = (where, entry)
    units = expand_units(project.read_symbols())
    tables = {item["name"] for item in project.facts if item["kind"] == "table"}
    assets, paths = [], {}
    for region in regions:
        picked = explicit.get(region["start"]) or default.get(region["class"])
        if picked is None:
            continue
        where, entry = picked
        name = _label_of(region, names)
        _refuse(where, region, name, names, units)
        if region.get("name") in tables:
            raise ProjectError(f"{where}: {name} is written from its table fact, not an asset")
        if entry["kind"] in SOURCE_KINDS and region.get("codec"):
            raise ProjectError(f"{where}: {name} is compressed; {entry['kind']} needs a region "
                               f"stored as it is")
        palette = None
        if "palette" in entry:
            spec = entry["palette"]
            source = by_name.get(spec["region"])
            if source is None:
                raise ProjectError(f"{where}: palette region {spec['region']!r} is unknown")
            palette = (source["start"], int(spec.get("word", 0)))
        path = entry["path"].replace("{name}", name)
        if path in paths:
            raise ProjectError(f"{where}: path {path} is also used by {paths[path]}")
        paths[path] = name
        assets.append(Asset(name, region["start"], region["end"], region.get("codec"),
                            entry["kind"], path, dict(entry.get("options") or {}), palette))
    return assets


def decoded_of(data: bytes, asset: Asset) -> bytes:
    raw = bytes(data[asset.start:asset.end])
    return decode(asset.codec, raw) if asset.codec else raw


def asset_error(asset: Asset, exc: Exception) -> ProjectError:
    """A codec, format or asset failure as a ProjectError naming the asset."""
    return ProjectError(f"asset {asset.name} ({asset.kind}, {asset.path}): {exc}")


def view_of(data: bytes, asset: Asset, regions: list[dict]) -> list[int] | None:
    if asset.kind != "tiles" or asset.palette is None:
        return None
    start, word = asset.palette
    source = next((r for r in regions if r["start"] == start), None)
    if source is None:
        raise ProjectError(f"{asset.name}: palette region at {start:06X} is not in the map")
    holder = Asset(source.get("name") or f"{start:06X}", source["start"], source["end"],
                   source.get("codec"), "binary", "")
    decoded = decoded_of(data, holder)
    if len(decoded) // 2 - word < 16 or word < 0:
        raise ProjectError(f"{asset.name}: palette {holder.name} has fewer than 16 words "
                           f"from word {word}")
    return [int.from_bytes(decoded[2 * (word + i):2 * (word + i) + 2], "big")
            for i in range(16)]


def layout(project, rom: bytes, names: dict[int, str], regions: list[dict],
           proven=None) -> Layout:
    proven = proven or prove(rom, project.facts)
    assets = resolve_assets(project, rom, names, regions)
    sources = {a.start: a for a in assets if a.is_source}
    fields = {item["region"] for item in proven.exprs}
    for asset in sources.values():
        if asset.name in fields:
            raise ProjectError(f"{asset.name}: an expr fact and a {asset.kind} asset both write "
                               f"it; keep one")
    found = binaries(project, rom, names, regions, set(sources), proven)
    check_file_names([b.name for b in found] + [a.name for a in sources.values()])
    return Layout(found, {a.start: a for a in assets if not a.is_source and not a.is_bank},
                  sources, {a.start: a for a in assets if a.is_bank}, proven)


def draw_form(rom: bytes, asset: Asset, decoded: bytes, regions: list[dict]) -> bytes:
    """The editable file of a region whose decoded bytes are `decoded`."""
    try:
        if asset.kind in TEXT_KINDS:
            return _mml().decompile_mml(decoded, TEXT_KINDS[asset.kind]).encode("utf-8")
        return export_asset(asset.kind, decoded, asset.options, view_of(rom, asset, regions))
    except ProjectError:
        raise
    except (ToolError, ValueError) as exc:
        raise asset_error(asset, exc) from exc


def read_form(rom: bytes, asset: Asset, blob: bytes) -> bytes:
    """The decoded bytes an editable file holds."""
    try:
        if asset.kind in TEXT_KINDS:
            return _mml().compile_mml(_text(blob), TEXT_KINDS[asset.kind], decoded_of(rom, asset))
        return import_asset(asset.kind, blob, asset.options, decoded_of(rom, asset))
    except (ToolError, ValueError) as exc:
        raise asset_error(asset, exc) from exc


def bank_files(asset: Asset, decoded: bytes) -> dict[str, tuple[int, bytes]]:
    """path -> (number in the table, WAV) of every sample of a bank."""
    try:
        return {asset.path.replace("{id}", f"{asset.options.get('first', 0) + s.number:02d}"): (
                    s.number, write_wav(_dac().decode_sample(s.blob), _rate(asset, s)))
                for s in _dac().read_bank(decoded, **asset.bank)}
    except ToolError as exc:
        raise asset_error(asset, exc) from exc


def _rate(asset: Asset, sample) -> int:
    return _dac().sample_rate(sample.pitch, asset.options.get("banked", False))


def edit_bank(asset: Asset, dump: bytes, base: bytes, blobs: dict[str, bytes]) -> bytes | None:
    """`base` (the region's decoded bytes) with the samples of the WAVs that
    differ from the dump's; None when none does. The bank in `base` must be
    the dump's: an edit there and in a WAV would be two answers."""
    try:
        samples = {sample.number: sample for sample in _dac().read_bank(dump, **asset.bank)}
        numbers = {path: number for path, (number, _) in bank_files(asset, dump).items()}
        edits = {}
        for path, blob in blobs.items():
            sample = samples[numbers[path]]
            try:
                values, rate = read_pcm_wav(blob)
            except ToolError as exc:
                raise ProjectError(f"{path}: {exc}") from exc
            expected = _rate(asset, sample)
            if abs(rate - expected) > RATE_TOLERANCE * expected:
                raise ProjectError(f"{path}: the driver plays it at {expected} Hz, not {rate}: "
                                   f"resample it")
            if values != _dac().decode_sample(sample.blob):
                edits[sample.number] = values
        if not edits:
            return None
        if base != dump and (_dac().read_bank(base, **asset.bank) != list(samples.values())):
            raise ProjectError(f"{', '.join(blobs)} and the samples in the region's .bin are "
                               f"both edited; keep one")
        return _dac().rebuild_bank(base, edits, **asset.bank)
    except ProjectError:
        raise
    except ToolError as exc:
        raise asset_error(asset, exc) from exc


def _text(blob: bytes) -> str:
    """Text as an editor saved it: UTF-8, with or without a mark, or Latin-1."""
    try:
        return blob.decode("utf-8-sig")
    except UnicodeDecodeError:
        return blob.decode("latin-1")


def moved_sections(asset: Asset, dump: bytes, data: bytes) -> dict[int, int]:
    """Where the tracks and voices of an edited song or effect went: old offset
    -> new offset in its region. Other regions may point at them."""
    if asset.kind not in TEXT_KINDS:
        return {}
    kind = TEXT_KINDS[asset.kind]
    before, after = _mml().section_offsets(dump, kind), _mml().section_offsets(data, kind)
    return {at: after[name] for name, at in before.items() if name in after}


def write_source(rom: bytes, asset: Asset, names: dict[int, str], proven) -> str:
    """The assembler source of a palette or of sprite attributes."""
    tree = next((b for b in proven.blocks if b.start == asset.start
                 and getattr(b, "offsets", None) is not None), None)
    return source_text(asset.kind, asset.name, rom, asset.start, asset.end, tree, names)


def check_assets(project, data: bytes) -> tuple[int, int, list[str]]:
    """(binary files, assets, problems): every asset gives back its region."""
    regions = regions_of(project.read_map(data))
    names = names_of(project, data)
    tree = layout(project, data, names, regions)
    problems = []
    for asset in [*tree.forms.values(), *tree.sources.values()]:
        try:
            decoded = decoded_of(data, asset)
            if asset.is_source:
                text = write_source(data, asset, names, tree.proven)
                back = source_bytes(text, asset.path, asset.start, names)
            else:
                back = read_form(data, asset, draw_form(data, asset, decoded, regions))
        except (ToolError, ProjectError, ValueError) as exc:
            problems.append(f"{asset.name} ({asset.kind}): {exc}")
            continue
        if back != decoded:
            problems.append(f"{asset.name} ({asset.kind}): export then import changes "
                            f"the decoded bytes")
    for asset in tree.banks.values():
        try:
            problems += _check_bank(asset, decoded_of(data, asset))
        except (ToolError, ProjectError, ValueError) as exc:
            problems.append(f"{asset.name} ({asset.kind}): {exc}")
    return (len(tree.binaries), len(tree.forms) + len(tree.sources) + len(tree.banks), problems)


def _check_bank(asset: Asset, decoded: bytes) -> list[str]:
    """The WAVs are no edit, and encoding every sample again loses no value."""
    files = bank_files(asset, decoded)
    if edit_bank(asset, decoded, decoded, {p: wav for p, (_, wav) in files.items()}) is not None:
        return [f"{asset.name} ({asset.kind}): its own WAVs read as edits"]
    dac = _dac()
    values = {s.number: dac.decode_sample(s.blob) for s in dac.read_bank(decoded, **asset.bank)}
    again = dac.read_bank(dac.rebuild_bank(decoded, values, **asset.bank), **asset.bank)
    return [f"{asset.name} ({asset.kind}): sample {s.number} changes when encoded again"
            for s in again if dac.decode_sample(s.blob)[:len(values[s.number])] != values[s.number]]
