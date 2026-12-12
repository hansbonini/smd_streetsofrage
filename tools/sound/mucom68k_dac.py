"""DAC samples of the MUCOM 68000 driver's Z80 player.

A sample starts with 16 bytes the player copies to its RAM: byte 0 is a repeat
count, bytes 1-15 are deltas. Then each nibble, the high one first, adds its
delta to the 8-bit DAC value, which starts at $80 and wraps; nibble 0 adds the
last delta again, as many times as the repeat count. A bank is a table of
5-byte entries (start and length, little-endian; pitch) and the samples one
after another. Several entries may play one sample at different pitches.

The pitch is the count of a DJNZ: one value takes 216 + 13 x pitch Z80 cycles,
6 more when the player reads the sample through the ROM window. Going in and
out of a repeat takes some more, so a sample full of them sounds a little low.
"""

from __future__ import annotations

from dataclasses import dataclass

from tools.common import ToolError

TABLE_SIZE = 16
ENTRY_SIZE = 5
Z80_CLOCK = 3579545
CYCLES, CYCLES_PER_PITCH, WINDOW_CYCLES = 216, 13, 6
WINDOW = 0x8000                     # the Z80 sees 32 KB of the ROM
_BEAM = 24


class DacError(ToolError):
    """Bytes or samples the player could not use."""


class _Full(DacError):
    """The samples do not fit in the bank."""


@dataclass
class Sample:
    number: int                     # the first table entry that plays it
    pitch: int                      # of that entry
    start: int                      # in the bank's bytes
    blob: bytes                     # delta table and nibbles


def sample_rate(pitch: int, banked: bool = False) -> int:
    cycles = CYCLES + CYCLES_PER_PITCH * (pitch or 256) + (WINDOW_CYCLES if banked else 0)
    return round(Z80_CLOCK / cycles)


def decode_sample(blob: bytes) -> bytes:
    """The 8-bit unsigned values the player writes to the DAC."""
    if len(blob) < TABLE_SIZE:
        raise DacError(f"a DAC sample needs its {TABLE_SIZE}-byte table, not {len(blob)} bytes")
    value, delta, out = 0x80, 0, bytearray()
    for byte in blob[TABLE_SIZE:]:
        for nibble in (byte >> 4, byte & 15):
            if nibble:
                delta = blob[nibble]
            for _ in range(1 if nibble else blob[0] or 256):
                value = (value + delta) & 0xFF
                out.append(value)
    return bytes(out)


def encode_sample(samples: bytes, table: bytes, *, repeats: bool = False) -> bytes:
    """`samples` as nibbles over the delta table (kept as it is): the closest
    path found. With `repeats`, every repeat the table allows (smaller, see
    above)."""
    if not samples:
        raise DacError("a DAC sample cannot be empty")
    table = bytes(table[:TABLE_SIZE])
    steps = {}
    for nibble in range(1, TABLE_SIZE):
        steps.setdefault(table[nibble], nibble)
    paths = {0x80: (0, None)}                   # value -> (squared error, (previous, nibble))
    for wanted in samples:
        reached = {}
        for value, (error, path) in paths.items():
            for delta, nibble in steps.items():
                then = (value + delta) & 0xFF
                total = error + (then - wanted) ** 2
                if then not in reached or total < reached[then][0]:
                    reached[then] = (total, (path, nibble))
        paths = dict(sorted(reached.items(), key=lambda item: (item[1][0], item[0]))[:_BEAM])
    path = min(paths.items(), key=lambda item: (item[1][0], item[0]))[1][1]
    nibbles = []
    while path is not None:
        path, nibble = path
        nibbles.append(nibble)
    nibbles.reverse()

    repeat, packed, at = table[0] or 256, [], 0
    while at < len(nibbles):
        packed.append(nibbles[at])
        at += 1
        while repeats and at + repeat <= len(nibbles) and len(set(nibbles[at - 1:at + repeat])) == 1:
            packed.append(0)
            at += repeat
    if len(packed) % 2:
        packed.append(steps.get(0, packed[-1] or nibbles[-1]))      # hold the last value
    return table + bytes(packed[i] << 4 | packed[i + 1] for i in range(0, len(packed), 2))


def _entries(data: bytes, table: int, count: int) -> list[tuple[int, int, int]]:
    if table < 0 or count < 1 or table + ENTRY_SIZE * count > len(data):
        raise DacError(f"a table of {count} samples at ${table:X} is not inside the "
                       f"{len(data)} bytes")
    return [(int.from_bytes(data[at:at + 2], "little"),
             int.from_bytes(data[at + 2:at + 4], "little"), data[at + 4])
            for at in range(table, table + ENTRY_SIZE * count, ENTRY_SIZE)]


def read_bank(data: bytes, *, table: int = 0, count: int, end: int | None = None,
              banked: bool = False) -> list[Sample]:
    """The distinct samples of a bank, in the order they are stored."""
    found: dict[int, Sample] = {}
    for number, (start, length, pitch) in enumerate(_entries(data, table, count)):
        if length == 0:
            continue
        if start in found:
            if len(found[start].blob) != length:
                raise DacError(f"entries {found[start].number} and {number} give one sample "
                               f"two lengths")
            continue
        if length < TABLE_SIZE or start + length > len(data):
            raise DacError(f"sample {number} (${start:X}, {length} bytes) is not inside the "
                           f"{len(data)} bytes")
        found[start] = Sample(number, pitch, start, bytes(data[start:start + length]))
    samples = [found[start] for start in sorted(found)]
    if not samples:
        raise DacError("the table plays no sample")
    for before, after in zip(samples, samples[1:]):
        if before.start + len(before.blob) != after.start:
            raise DacError(f"samples {before.number} and {after.number} are not one after the "
                           f"other")
    return samples


def rebuild_bank(data: bytes, edits: dict[int, bytes], *, table: int = 0, count: int,
                 end: int | None = None, banked: bool = False) -> bytes:
    """`_rebuild` without repeats, or with them when only so the samples fit."""
    options = {"table": table, "count": count, "end": end, "banked": banked}
    try:
        return _rebuild(data, edits, False, **options)
    except _Full:
        return _rebuild(data, edits, True, **options)


def _rebuild(data: bytes, edits: dict[int, bytes], repeats: bool, *, table: int, count: int,
             end: int | None, banked: bool) -> bytes:
    """The bank with some samples replaced (number -> 8-bit values): encoded
    again, placed one after another, with the table following. With `end` the
    size stays the same and the samples must stop there."""
    samples = read_bank(data, table=table, count=count)
    unknown = set(edits) - {sample.number for sample in samples}
    if unknown:
        raise DacError(f"no sample {min(unknown)} in the table")
    if not edits:
        return bytes(data)
    first, last = samples[0].start, samples[-1].start + len(samples[-1].blob)
    blobs = [encode_sample(edits[s.number], s.blob, repeats=repeats) if s.number in edits else s.blob
             for s in samples]
    if end is None and (sum(map(len, blobs)) - (last - first)) % 2:
        # Keep what follows the bank on the same parity: two more nibbles of no change.
        at = next(i for i in range(len(samples) - 1, -1, -1) if samples[i].number in edits)
        hold = next((n for n in range(1, TABLE_SIZE) if blobs[at][n] == 0), 1)
        blobs[at] += bytes((hold << 4 | hold,))
    moved, body, position = {}, b"", first
    for sample, blob in zip(samples, blobs):
        moved[sample.start] = position, len(blob)
        body += blob
        position += len(blob)
    limit = end if end is not None else WINDOW if banked else 0x10000
    if position > limit:
        raise _Full(f"the samples take {position - first} bytes and only {limit - first} "
                       f"fit: shorten one by about {2 * (position - limit)} values")
    out = bytearray(data[:first]) + body
    out += bytes(end - position) + data[end:] if end is not None else data[last:]
    for number, (start, length, _) in enumerate(_entries(data, table, count)):
        at = table + ENTRY_SIZE * number
        if start in moved:
            start, size = moved[start]
            out[at:at + 2] = start.to_bytes(2, "little")
            out[at + 2:at + 4] = (size if length else 0).to_bytes(2, "little")
    return bytes(out)
