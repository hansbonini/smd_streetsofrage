"""MUCOM 68000 songs and sound effects as MML text, and back.

`decompile_mml` writes a text that `compile_mml` turns into the same bytes;
edited text compiles to a song the driver plays. The language, in short (the
full table is in this package's README):

    #song                       or #effect
    #track FM1 a4               channels in header order: a attenuation, e envelope (PSG)
    [FM1]                       tracks in the order they are stored
    @2 v17 o4 l12 c d+ e24 r12 > c  [ g / a ]4  L f & f
    [voices]
    @0 alg 4 fb 7               then one line per operator

Lengths are driver ticks. Commands the language has no word for, and bytes no
track reaches, are written as numbers, so nothing is lost.
"""

from __future__ import annotations

import re
from dataclasses import dataclass, field

from tools.common import ToolError

from .mucom68k import FM_COMMANDS, LFO_MODES, PSG_COMMANDS, VOICE_SIZE

KINDS = ("song", "effect")
NOTES = ("c", "c+", "d", "d+", "e", "f", "f+", "g", "g+", "a", "a+", "b")
SEMITONES = {name: number for number, name in enumerate(NOTES) if len(name) == 1}
FM_NAMES = ("FM1", "FM2", "FM3", "FM4", "FM5", "DAC")
EFFECT_CHANNELS = {0: "FM1", 1: "FM2", 2: "FM3", 4: "FM4", 5: "FM5", 0xC0: "PSG1",
                   0xA0: "PSG2", 0x80: "PSG3"}
LONGEST_NOTE, LONGEST_REST = 0x7F, 0x6F
LFO_WORDS = {1: "MF0", 2: "MF1", 3: "MD", 4: "MS", 5: "MA", 6: "MP"}
PLUS = 0x2B                         # the third byte of a relative detune
WIDTH = 76
VOICE_COLUMNS = ("AR", "DR", "SR", "RR", "SL", "TL", "KS", "ML", "DT", "AM")
# column -> (register group, shift, bits); a group holds the operators 1, 3, 2, 4
VOICE_FIELDS = {"DT": (0, 4, 3), "ML": (0, 0, 4), "TL": (1, 0, 7), "KS": (2, 6, 2),
                "AR": (2, 0, 5), "AM": (3, 7, 1), "DR": (3, 0, 5), "SR": (4, 0, 5),
                "SL": (5, 4, 4), "RR": (5, 0, 4)}
OPERATOR_PLACE = (0, 2, 1, 3)


class MmlError(ToolError):
    """Bytes that are no song, or a text that does not compile."""


def _word(data: bytes, at: int) -> int:
    if at < 0 or at + 2 > len(data):
        raise MmlError(f"the header or a track runs past the {len(data)} bytes")
    return data[at] << 8 | data[at + 1]


def _signed(value: int, bits: int) -> int:
    return value - (1 << bits) if value >> bits - 1 & 1 else value


# -- reading -----------------------------------------------------------------

@dataclass
class _Channel:
    name: str
    offset: int
    attenuation: int                # added to the level of every note: quieter
    envelope: int | None = None


def _header(data: bytes, kind: str) -> tuple[list[_Channel], int]:
    """(channels, header size)."""
    if kind not in KINDS:
        raise MmlError(f"{kind!r} is not a song or an effect")
    if len(data) < 6:
        raise MmlError("too short for a header")
    if kind == "effect":
        name = EFFECT_CHANNELS.get(data[3])
        if name is None:
            raise MmlError(f"channel id ${data[3]:02X} is not one an effect can use")
        return [_Channel(name, _word(data, 4), data[2])], 6
    fm, psg, at, channels = data[2], data[3], 4, []
    if fm > len(FM_NAMES) or psg > 3 or not fm + psg:
        raise MmlError(f"{fm} FM and {psg} PSG channels are more than the driver has")
    for index in range(fm):
        channels.append(_Channel(FM_NAMES[index], _word(data, at), data[at + 2]))
        at += 3
    for index in range(psg):
        channels.append(_Channel(f"PSG{index + 1}", _word(data, at), data[at + 2], data[at + 3]))
        at += 4
    return channels, at


def _params(data: bytes, at: int, psg: bool) -> int:
    """Parameter bytes of the command at `at`."""
    size = (PSG_COMMANDS if psg else FM_COMMANDS)[data[at]]
    if size is None:
        raise MmlError(f"command ${data[at]:02X} at offset ${at:X} is not valid on a PSG channel")
    if size == "jump":
        return 2
    if size == "lfo":
        mode = data[at + 1] if at + 1 < len(data) else None
        if mode not in LFO_MODES:
            raise MmlError(f"LFO mode {mode} at offset ${at:X} is not valid")
        return 1 + LFO_MODES[mode]
    return size


def _events(data: bytes, start: int, psg: bool) -> tuple[list[tuple[int, int]], int]:
    """((offset, size) of each event of a track, offset after it)."""
    events, at = [], start
    while at < len(data):
        value = data[at]
        size = (1 if value == 0 or 0x80 <= value < 0xF0 else 2 if value < 0x80
                else 1 + _params(data, at, psg))
        if at + size > len(data):
            break
        events.append((at, size))
        at += size
        if value in (0, 0xFF):
            return events, at
    raise MmlError(f"the track at offset ${start:X} does not end")


def _loops(data: bytes, events: list[tuple[int, int]]) -> set[int]:
    """The offsets of the loop commands that form whole loops as the compiler
    lays them out; any other is written as bytes."""
    def low(at: int) -> int:
        return data[at] | data[at + 1] << 8

    good, stack = set(), []
    for at, _ in events:
        value, param = data[at], at + 1
        if value == 0xF5:
            stack.append((at, []))
        elif value == 0xFE and stack:
            stack[-1][1].append(at)
        elif value == 0xF6 and stack:
            begin, exits = stack.pop()
            after = param + 4
            if begin + 1 + low(begin + 1) != param + 1 or param + 2 - low(param + 2) != begin + 3:
                continue
            good |= {begin, at}
            good |= {leave for leave in exits if leave + 5 + low(leave + 1) == after}
    return good


class _Track:
    """Writes the events of one track as text."""

    def __init__(self, data: bytes, name: str) -> None:
        self.data, self.name = data, name
        self.psg, self.dac = name.startswith("PSG"), name == "DAC"
        self.octave: int | None = None
        self.length: int | None = None
        self.tokens: list[str] = []

    def note(self, at: int, ahead: list[int]) -> None:
        length, value = self.data[at], self.data[at + 1]
        octave, tone = value >> 4, value & 15
        if tone >= len(NOTES) or octave > 7:
            self.tokens.append(f"{{${length:02X},${value:02X}}}")
            return
        if octave != self.octave:
            step = octave - self.octave if self.octave is not None else 0
            self.tokens.append({1: ">", -1: "<"}.get(step, f"o{octave}"))
            self.octave = octave
        self.timed(NOTES[tone], length, ahead)

    def timed(self, word: str, length: int, ahead: list[int]) -> None:
        """A note or rest; two of a new length in a row are worth an `l`."""
        if length != self.length and ahead[:2] == [length] * 2:
            self.tokens.append(f"l{length}")
            self.length = length
        self.tokens.append(word if length == self.length else f"{word}{length}")

    def command(self, at: int, size: int, loops: set[int]) -> str:
        data = self.data
        value, params = data[at], data[at + 1:at + size]
        raw = "{" + ",".join(f"${b:02X}" for b in data[at:at + size]) + "}"
        if value == 0xF0:
            return f"s{params[0] - 1:02d}" if self.dac and 0 < params[0] < 0x80 else f"@{params[0]}"
        if value == 0xF1:
            return f"v{params[0]}" if params[0] < 0x80 else raw
        if value == 0xF2:
            amount = _signed(params[0] | params[1] << 8, 16)
            return f"D{amount}" + ("" if params[2] == 0 else ",+" if params[2] == PLUS
                                   else f",${params[2]:02X}")
        if value == 0xF3:
            return f"q{params[0]}"
        if value == 0xF4:
            if params[0] == 0:
                amount = _signed(params[3] | params[4] << 8, 16)
                return f"M{params[1]},{params[2]},{amount},{params[5]}"
            word = LFO_WORDS[params[0]]
            if len(params) == 1:
                return word
            return word + str(params[1] if len(params) == 2
                              else _signed(params[1] | params[2] << 8, 16))
        if value in (0xF5, 0xF6, 0xFE):
            if at not in loops:
                return raw
            if value == 0xF6:
                return f"]{params[1]}" + (f",{params[0]}" if params[0] != params[1] else "")
            return "[" if value == 0xF5 else "/"
        if value == 0xF7:
            return f"w{params[0]}" if self.psg else "S" + ",".join(f"${b:02X}" for b in params)
        if value == 0xF8:
            return f"p{params[0]}" if self.psg or params[0] < 4 else raw
        if value == 0xFA and not self.psg:
            return f"y${params[0]:02X},${params[1]:02X}"
        if value == 0xFB:
            return f"v{_signed(params[0], 8):+d}"
        if value == 0xFC:
            return "H" + ",".join(map(str, params))
        if value == 0xFD:
            return "&"
        return raw

    def text(self, events: list[tuple[int, int]]) -> str:
        data, loops = self.data, _loops(self.data, events)
        last = events[-1][0]
        point = last + 2 + _signed(_word(data, last + 1), 16) if data[last] == 0xFF else None
        if point is not None and point not in {at for at, _ in events[:-1]}:
            raise MmlError(f"{self.name}: the loop point is not at a command of its track")
        lengths = [data[at] & 0x7F for at, _ in events if 0 < data[at] < 0xF0]
        timed = 0
        for at, size in events[:-1]:
            if at == point:
                self.tokens.append("L")
            if data[at] < 0xF0:
                ahead = lengths[timed:timed + 2]
                timed += 1
                if data[at] < 0x80:
                    self.note(at, ahead)
                else:
                    self.timed("r", data[at] & 0x7F, ahead)
            else:
                self.tokens.append(self.command(at, size, loops))
        lines, line = [], ""
        for token in self.tokens:
            if line and (len(line) + 1 + len(token) > WIDTH or token == "L"):
                lines.append(line)
                line = ""
            line = f"{line} {token}" if line else token
        return "\n".join(lines + ([line] if line else []))


def _numbers(data: bytes) -> str:
    return "\n".join(",".join(f"${b:02X}" for b in data[at:at + 16])
                     for at in range(0, len(data), 16))


def _voice_bytes(algorithm: int, feedback: int, rows: list[list[int]]) -> bytes:
    out = bytearray(VOICE_SIZE)
    for place, row in zip(OPERATOR_PLACE, rows):
        for column, value in zip(VOICE_COLUMNS, row):
            group, shift, _ = VOICE_FIELDS[column]
            out[4 * group + place] |= value << shift
    out[24] = feedback << 3 | algorithm
    return bytes(out)


def _voice_text(number: int, voice: bytes) -> str:
    algorithm, feedback = voice[24] & 7, voice[24] >> 3 & 7
    rows = [[voice[4 * group + place] >> shift & (1 << bits) - 1
             for group, shift, bits in (VOICE_FIELDS[column] for column in VOICE_COLUMNS)]
            for place in OPERATOR_PLACE]
    if _voice_bytes(algorithm, feedback, rows) != voice:
        return f"@{number} raw " + ",".join(f"${b:02X}" for b in voice)
    head = "; " + ",".join(f"{column:>3}" for column in VOICE_COLUMNS)
    body = ["  " + ",".join(f"{value:>3}" for value in row) + f"   ; operator {n + 1}"
            for n, row in enumerate(rows)]
    return "\n".join([f"@{number} alg {algorithm} fb {feedback}", head, *body])


def _parts(data: bytes, kind: str):
    """(channels, header size, [(start, end, names, events)] in storage order).
    The voices are the part named `voices`, without events."""
    channels, size = _header(data, kind)
    tracks: dict[int, list[str]] = {}
    for channel in channels:
        tracks.setdefault(channel.offset, []).append(channel.name)
    parts, used = [], set()
    for start, names in tracks.items():
        if len({(name.startswith("PSG"), name == "DAC") for name in names}) > 1:
            raise MmlError(f"{' and '.join(names)} share a track but read it differently")
        events, end = _events(data, start, names[0].startswith("PSG"))
        parts.append((start, end, names, events))
        if names[0].startswith("FM"):
            used |= {data[at + 1] for at, _ in events if data[at] == 0xF0}
    at = _signed(_word(data, 0), 16)
    if used and size <= at and at + VOICE_SIZE * (max(used) + 1) <= len(data):
        parts.append((at, at + VOICE_SIZE * (max(used) + 1), ["voices"], None))
    parts.sort(key=lambda part: part[0])
    position = size
    for start, end, names, _ in parts:
        if start < position:
            raise MmlError(f"{names[0]} at offset ${start:X} overlaps what is before it")
        position = end
    return channels, size, parts


def section_offsets(data: bytes, kind: str) -> dict[str, int]:
    """Where each track and the voices start in a song or effect."""
    return {name: start for start, _, names, _ in _parts(data, kind)[2] for name in names}


def decompile_mml(data: bytes, kind: str) -> str:
    """The text of a song or effect; `compile_mml` gives back `data`."""
    data = bytes(data)
    channels, position, parts = _parts(data, kind)
    lines = [f"#{kind}"]
    for channel in channels:
        envelope = "" if channel.envelope is None else f" e{channel.envelope}"
        lines.append(f"#track {channel.name} a{_signed(channel.attenuation, 8)}{envelope}")
    if not any(names == ["voices"] for _, _, names, _ in parts):
        lines.append("#voices elsewhere")
    for start, end, names, events in parts:
        if start > position:
            lines += ["", "[raw]", _numbers(data[position:start])]
        lines += ["", f"[{' '.join(names)}]"]
        if events is None:
            lines += [_voice_text(number, data[at:at + VOICE_SIZE])
                      for number, at in enumerate(range(start, end, VOICE_SIZE))]
        else:
            lines.append(_Track(data, names[0]).text(events))
        position = end
    if position < len(data):
        lines += ["", "[raw]", _numbers(data[position:])]
    return "\n".join(lines) + "\n"


# -- writing -----------------------------------------------------------------

_BYTE = r"(?:\$[0-9A-Fa-f]+|\d+)"
_TOKEN = re.compile(rf"""
    (?P<raw>\{{[^}}]*\}}) | (?P<note>[a-g][+#-]?)(?P<ticks>\d*) | r(?P<rest>\d*)
  | v(?P<step>[+-]\d+) | v(?P<volume>\d+) | o(?P<octave>\d+) | l(?P<length>\d+)
  | @(?P<voice>\d+) | s(?P<sample>\d+) | q(?P<gate>\d+) | p(?P<pan>\d+) | w(?P<noise>\d+)
  | D(?P<detune>[+-]?\d+)(?:,(?P<how>\+|{_BYTE}))?
  | MF(?P<switch>[01]) | M(?P<set>[DSAP])(?P<value>-?\d+) | M(?P<lfo>\d+,\d+,-?\d+,\d+)
  | S(?P<special>{_BYTE}(?:,{_BYTE}){{3}})
  | y(?P<register>{_BYTE},{_BYTE}) | H(?P<hardware>\d+,\d+,\d+)
  | \](?P<times>\d+)(?:,(?P<other>\d+))? | (?P<sign>[<>&/\[L])
""", re.VERBOSE)
_NAME = r"(?:FM\d|PSG\d|DAC)"
_SECTION = re.compile(rf"\[({_NAME}(?: {_NAME})*|voices|raw)\]$")
_TRACK = re.compile(rf"#track ({_NAME}) a(-?\d+)(?: e(\d+))?$")


def _limit(value: int, low: int, high: int, what: str) -> int:
    if not low <= value <= high:
        raise MmlError(f"{what} {value} is not from {low} to {high}")
    return value


def _number(text: str) -> int:
    text = text.strip()
    try:
        value = int(text[1:], 16) if text.startswith("$") else int(text)
    except ValueError:
        raise MmlError(f"{text!r} is not a number") from None
    if not 0 <= value <= 0xFF:
        raise MmlError(f"{text} is not a byte")
    return value


@dataclass
class _Compiler:
    """The bytes of one track."""

    psg: bool
    dac: bool
    out: bytearray = field(default_factory=bytearray)
    octave: int | None = None
    length: int | None = None
    point: int | None = None
    loops: list = field(default_factory=list)       # (offset of $F5, exits, line)
    voices: set = field(default_factory=set)

    def ticks(self, text: str) -> int:
        ticks = int(text) if text else self.length
        if ticks is None:
            raise MmlError("a note or rest needs a length: give one, or an l before it")
        if ticks < 1:
            raise MmlError("the length must be at least 1")
        return ticks

    def add(self, match: re.Match, line: int) -> None:
        g = match.groupdict()
        if g["note"]:
            self.note(g["note"], g["ticks"])
        elif g["rest"] is not None:
            left = self.ticks(g["rest"])
            while left > LONGEST_REST:
                self.out.append(0x80 | LONGEST_REST)
                left -= LONGEST_REST
            self.out.append(0x80 | left)
        elif g["raw"]:
            self.out += bytes(_number(text) for text in g["raw"][1:-1].split(","))
        elif g["sign"]:
            self.sign(g["sign"], line)
        elif g["times"]:
            self.close(_limit(int(g["times"]), 1, 255, "loop count"),
                       _limit(int(g["other"] or g["times"]), 0, 255, "loop byte"))
        elif g["octave"]:
            self.octave = _limit(int(g["octave"]), 0, 7, "octave")
        elif g["length"]:
            self.length = self.ticks(g["length"])
        else:
            self.out += self.command(g)

    def note(self, name: str, ticks: str) -> None:
        if self.octave is None:
            raise MmlError("give the octave (o) before the first note")
        tone = SEMITONES[name[0]] + {"+": 1, "#": 1, "-": -1}.get(name[1:], 0)
        value = 12 * self.octave + tone
        if not 0 <= value < 96:
            raise MmlError(f"{name} at octave {self.octave} is outside octave 0 to 7")
        byte, left = value // 12 << 4 | value % 12, self.ticks(ticks)
        while left > LONGEST_NOTE:                      # longer than a byte holds: tied notes
            self.out += bytes((LONGEST_NOTE, byte, 0xFD))
            left -= LONGEST_NOTE
        self.out += bytes((left, byte))

    def sign(self, sign: str, line: int) -> None:
        if sign in "<>":
            if self.octave is None:
                raise MmlError(f"give the octave (o) before {sign}")
            self.octave = _limit(self.octave + (1 if sign == ">" else -1), 0, 7, "octave")
        elif sign == "&":
            self.out.append(0xFD)
        elif sign == "L":
            if self.point is not None:
                raise MmlError("a second L: a track has one loop point")
            if self.loops:
                raise MmlError("L inside [ ]: the loop point must be outside every loop")
            self.point = len(self.out)
        elif sign == "[":
            self.loops.append((len(self.out), [], line))
            self.out += bytes((0xF5, 0, 0))
        else:
            if not self.loops:
                raise MmlError("/ is only for the inside of a [ ] loop")
            self.loops[-1][1].append(len(self.out))
            self.out += bytes((0xFE, 0, 0))

    def close(self, count: int, other: int) -> None:
        if not self.loops:
            raise MmlError("] without a [")
        begin, exits, _ = self.loops.pop()
        at = len(self.out)
        self.out += bytes((0xF6, other, count)) + (at - begin).to_bytes(2, "little")
        self.out[begin + 1:begin + 3] = (at + 1 - begin).to_bytes(2, "little")
        for leave in exits:
            self.out[leave + 1:leave + 3] = (len(self.out) - leave - 5).to_bytes(2, "little")

    def command(self, g: dict) -> bytes:
        def one(code: int, key: str, what: str, high: int = 255) -> bytes:
            return bytes((code, _limit(int(g[key]), 0, high, what)))

        def word(value: int, what: str) -> bytes:
            return (_limit(value, -0x8000, 0x7FFF, what) & 0xFFFF).to_bytes(2, "little")

        if g["voice"]:
            if not self.psg and not self.dac:
                self.voices.add(int(g["voice"]))
            return one(0xF0, "voice", "voice")
        if g["sample"]:
            if not self.dac:
                raise MmlError("s plays a sample: it is for the DAC channel")
            return bytes((0xF0, _limit(int(g["sample"]), 0, 0x7E, "sample") + 1))
        if g["step"]:
            return bytes((0xFB, _limit(int(g["step"]), -128, 127, "volume step") & 0xFF))
        if g["volume"]:
            return one(0xF1, "volume", "volume", 127)
        if g["detune"]:
            how = {None: 0, "+": PLUS}.get(g["how"])
            return (b"\xF2" + word(int(g["detune"]), "detune")
                    + bytes((_number(g["how"]) if how is None else how,)))
        if g["gate"]:
            return one(0xF3, "gate", "gate")
        if g["switch"]:
            return bytes((0xF4, 1 + int(g["switch"])))
        if g["set"]:
            mode, value = {"D": 3, "S": 4, "A": 5, "P": 6}[g["set"]], int(g["value"])
            return bytes((0xF4, mode)) + (word(value, "LFO step") if mode == 5
                                          else bytes((_limit(value, 0, 255, "LFO value"),)))
        if g["lfo"]:
            delay, speed, step, depth = map(int, g["lfo"].split(","))
            return (bytes((0xF4, 0, _limit(delay, 0, 255, "LFO delay"),
                           _limit(speed, 0, 255, "LFO speed")))
                    + word(step, "LFO step") + bytes((_limit(depth, 0, 255, "LFO depth"),)))
        if g["noise"]:
            if not self.psg:
                raise MmlError("w sets the noise: it is for a PSG channel")
            return one(0xF7, "noise", "noise")
        if g["pan"]:
            return one(0xF8, "pan", "pan", 255 if self.psg else 3)
        key, code = next((k, c) for k, c in (("special", 0xF7), ("register", 0xFA),
                                             ("hardware", 0xFC)) if g[k])
        if self.psg:
            raise MmlError("S, y and H set YM2612 registers: they are for FM channels")
        return bytes((code, *(_number(text) for text in g[key].split(","))))

    def finish(self) -> bytes:
        if self.loops:
            raise MmlError(f"line {self.loops[-1][2]}: a [ is never closed by ]")
        if self.point is None:
            return bytes(self.out) + b"\x00"
        if self.point == len(self.out):
            raise MmlError("nothing follows L: the song would loop without end")
        return bytes(self.out) + b"\xFF" + (
            (self.point - len(self.out) - 2) & 0xFFFF).to_bytes(2, "big")


def _at(line: int, exc: ToolError) -> MmlError:
    text = str(exc)
    return MmlError(text if text.startswith("line ") else f"line {line}: {text}")


def _track(lines: list[tuple[int, str]], name: str, number: int) -> tuple[bytes, set[int]]:
    compiler = _Compiler(name.startswith("PSG"), name == "DAC")
    try:
        for number, text in lines:
            at = 0
            while at < len(text):
                if text[at].isspace():
                    at += 1
                    continue
                match = _TOKEN.match(text, at)
                if match is None:
                    raise MmlError(f"{text[at:].split()[0]!r} is not understood")
                compiler.add(match, number)
                at = match.end()
        return compiler.finish(), compiler.voices
    except ToolError as exc:
        raise _at(number, exc) from None


def _voices(lines: list[tuple[int, str]]) -> bytes:
    out, at = b"", 0
    while at < len(lines):
        number, text = lines[at]
        try:
            head = re.match(r"@(\d+) (?:alg (\d+) fb (\d+)|raw (.+))$", " ".join(text.split()))
            if head is None:
                raise MmlError("a voice starts with: @number alg 0-7 fb 0-7")
            if int(head[1]) != len(out) // VOICE_SIZE:
                raise MmlError(f"voice @{head[1]} is out of order: the next is "
                               f"@{len(out) // VOICE_SIZE}")
            at += 1
            if head[4]:
                voice = bytes(_number(part) for part in head[4].split(","))
                if len(voice) != VOICE_SIZE:
                    raise MmlError(f"a raw voice has {VOICE_SIZE} bytes, not {len(voice)}")
                out += voice
                continue
            rows = []
            for number, text in lines[at:at + 4]:
                row = [int(v) if v.strip().isdigit() else -1 for v in text.split(",")]
                if len(row) != len(VOICE_COLUMNS):
                    raise MmlError(f"an operator has {len(VOICE_COLUMNS)} values "
                                   f"({' '.join(VOICE_COLUMNS)})")
                for column, value in zip(VOICE_COLUMNS, row):
                    _limit(value, 0, (1 << VOICE_FIELDS[column][2]) - 1, column)
                rows.append(row)
            if len(rows) != 4:
                raise MmlError("a voice has four operator lines")
            at += 4
            out += _voice_bytes(_limit(int(head[2]), 0, 7, "alg"),
                                _limit(int(head[3]), 0, 7, "fb"), rows)
        except ToolError as exc:
            raise _at(number, exc) from None
    return out


def _read_text(text: str, kind: str):
    """(channels, sections, whether the voices are elsewhere)."""
    channels, sections, kinds, elsewhere = [], [], [], False
    for number, line in enumerate(text.replace("\r\n", "\n").split("\n"), 1):
        line = line.split(";", 1)[0].strip()
        if not line:
            continue
        track, section = _TRACK.match(" ".join(line.split())), _SECTION.match(line)
        try:
            if track:
                channels.append((track[1], _limit(int(track[2]), -128, 127, "attenuation") & 0xFF,
                                 _limit(int(track[3] or 0), 0, 255, "envelope")))
            elif section:
                sections.append((section[1], number, []))
            elif line == "#voices elsewhere":
                elsewhere = True
            elif line[0] == "#" and line[1:] in KINDS:
                kinds.append(line[1:])
            elif line[0] == "#" or not sections:
                raise MmlError(f"{line!r} is not understood here")
            else:
                sections[-1][2].append((number, line))
        except ToolError as exc:
            raise _at(number, exc) from None
    if kinds != [kind]:
        raise MmlError(f"the text must have one line #{kind}")
    return channels, sections, elsewhere


def compile_mml(text: str, kind: str, original: bytes = b"") -> bytes:
    """The song or effect of a text. `original` gives the voice table offset
    of one whose voices are `elsewhere`."""
    channels, sections, elsewhere = _read_text(text, kind)
    names = [name for name, _, _ in channels]
    fm = sum(not name.startswith("PSG") for name in names)
    if kind == "song":
        wanted = list(FM_NAMES[:fm]) + [f"PSG{i + 1}" for i in range(len(names) - fm)]
        if not names or names != wanted or len(names) - fm > 3:
            raise MmlError("the #track lines must be FM1-FM5 and DAC, then PSG1-PSG3, in order, "
                           "with none left out")
        size = 4 + 3 * fm + 4 * (len(names) - fm)
    else:
        if len(names) != 1 or names[0] not in EFFECT_CHANNELS.values():
            raise MmlError("an effect has one #track line, on an FM or PSG channel")
        size = 6

    body, offsets, used, voices = b"", {}, set(), 0
    for name, number, lines in sections:
        if name == "raw":
            try:
                body += bytes(_number(part) for _, line in lines for part in line.split(","))
            except ToolError as exc:
                raise _at(number, exc) from None
            continue
        for part in name.split():
            if part in offsets:
                raise MmlError(f"line {number}: a second [{part}]")
            if part != "voices" and part not in names:
                raise MmlError(f"line {number}: [{part}] has no #track line")
            offsets[part] = size + len(body)
        if name == "voices":
            table = _voices(lines)
            voices = len(table) // VOICE_SIZE
            body += table
        else:
            track, numbers = _track(lines, name.split()[0], number)
            body += track
            used |= numbers
    for name in names:
        if name not in offsets:
            raise MmlError(f"#track {name} has no [{name}] section")
    if "voices" in offsets:
        if elsewhere:
            raise MmlError("#voices elsewhere and a [voices] section: keep one")
        if used and max(used) >= voices:
            raise MmlError(f"voice @{max(used)} is used, but [voices] has only {voices}")
        table_at = offsets["voices"]
    elif elsewhere and len(original) >= 2:
        table_at = _word(original, 0)
    else:
        raise MmlError("no [voices] section (or a line #voices elsewhere)")
    if size + len(body) > 0x8000:
        raise MmlError(f"{size + len(body)} bytes are more than the offsets can reach")

    header = table_at.to_bytes(2, "big")
    if kind == "effect":
        name, attenuation, _ = channels[0]
        channel = next(number for number, known in EFFECT_CHANNELS.items() if known == name)
        return header + bytes((attenuation, channel)) + offsets[name].to_bytes(2, "big") + body
    header += bytes((fm, len(names) - fm))
    for name, attenuation, envelope in channels:
        header += offsets[name].to_bytes(2, "big") + bytes((attenuation,))
        if name.startswith("PSG"):
            header += bytes((envelope,))
    return header + body
