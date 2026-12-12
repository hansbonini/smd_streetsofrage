"""MUCOM 68000 (Yuzo Koshiro) song and sound effect data: layout and extent.

The 68000 driver reads MUCOM-style track bytecode. Everything here follows
the driver's own readers; see docs/sound_drivers/mucom-68000.md.

Track bytes
  $00        end of the track
  $01-$7F    duration, followed by one note byte
  $81-$EF    duration (low 7 bits) of a rest: no note byte follows
  $F0-$FF    command; FM and PSG channels have their own command sets
             (a channel is PSG when bit 7 of its channel id is set)

Loop offsets (`$F5`, `$F6`, `$FE`) are little-endian words; the jump `$FF`
is a big-endian signed word counted from its second byte. A jump ends the
linear reading of a track (it is the loop point of a song).

Song header (offsets from the header start)
  +0 word    voice table offset
  +2 byte    FM channel count (the DAC channel included)
  +3 byte    PSG channel count
  then one 3-byte entry per FM channel (word track offset, attenuation) and
  one 4-byte entry per PSG channel (word track offset, attenuation, envelope).

Sound effect header
  +0 word    voice table offset, signed (effects share voice tables)
  +2 byte    attenuation
  +3 byte    channel id
  +4 word    track offset

A voice is 25 bytes ($19): 24 operator register values and the
feedback/algorithm byte; voice n is at n x 25 in the table.
"""

from __future__ import annotations

from dataclasses import dataclass, field

from tools.common import ToolError

VOICE_SIZE = 25

# parameter bytes per command; "lfo" and "jump" are read specially, None is
# a command the driver cannot run (the PSG $FC handler loops forever)
FM_COMMANDS = {0xF0: 1, 0xF1: 1, 0xF2: 3, 0xF3: 1, 0xF4: "lfo", 0xF5: 2, 0xF6: 4,
               0xF7: 4, 0xF8: 1, 0xF9: 0, 0xFA: 2, 0xFB: 1, 0xFC: 3, 0xFD: 0,
               0xFE: 2, 0xFF: "jump"}
PSG_COMMANDS = {**FM_COMMANDS, 0xF0: 1, 0xF1: 1, 0xF7: 1, 0xF8: 1, 0xF9: 1, 0xFA: 1,
                0xFB: 1, 0xFC: None}
# $F4 (LFO): the first parameter selects a mode with its own parameter bytes
LFO_MODES = {0: 5, 1: 0, 2: 0, 3: 1, 4: 1, 5: 2, 6: 1}
MAX_TRACK_BYTES = 0x10000


class MucomError(ToolError):
    """Bytes that the driver could not read as a song or sound effect."""


@dataclass
class Layout:
    """The parts of a song or effect: header, every track run and the voices.

    Parts need not be contiguous: effects share voice tables, so a voice
    table may lie inside another effect. Which parts a region owns is decided
    by whoever knows the neighbouring regions.
    """

    start: int
    tracks: int
    voices: int                                     # voices used (0 = none)
    spans: list = field(default_factory=list)       # sorted (start, end) of every part
    links: list = field(default_factory=list)       # (at, type, base, target): relative offsets


def _byte(data: bytes, at: int) -> int:
    if not 0 <= at < len(data):
        raise MucomError(f"track runs outside the image at {at:06X}")
    return data[at]


def _word(data: bytes, at: int, signed: bool = False) -> int:
    value = _byte(data, at) << 8 | _byte(data, at + 1)
    return value - 0x10000 if signed and value & 0x8000 else value


def read_track(data: bytes, start: int, psg: bool,
               links: list | None = None) -> tuple[list[tuple[int, int]], set[int]]:
    """(spans, voice numbers used) of the track at `start`, following its loops.
    Its relative offsets are appended to `links`."""
    links = [] if links is None else links
    commands = PSG_COMMANDS if psg else FM_COMMANDS
    seen, todo, voices, spans = set(), [start], set(), []
    while todo:
        at = begin = todo.pop()
        while at not in seen:
            if len(seen) > MAX_TRACK_BYTES:
                raise MucomError(f"track at {start:06X} does not end")
            seen.add(at)
            value = _byte(data, at)
            if value < 0xF0:
                if value == 0:
                    at += 1
                    break
                at += 1 if value & 0x80 else 2
                continue
            size = commands[value]
            if size is None:
                raise MucomError(f"command {value:02X} at {at:06X} is not valid on "
                                 f"{'a PSG' if psg else 'an FM'} channel")
            param = at + 1
            if value == 0xF0 and not psg:
                voices.add(_byte(data, param))
            if size == "jump":
                todo.append(param + 1 + _word(data, param, signed=True))
                links.append((param, "w", param + 1, todo[-1]))
                at = param + 2
                break
            if size == "lfo":
                mode = _byte(data, param)
                if mode not in LFO_MODES:
                    raise MucomError(f"LFO mode {mode} at {at:06X} is not valid")
                size = 1 + LFO_MODES[mode]
            if value == 0xFE:                       # loop exit: forward target
                todo.append(param + 4 + (_byte(data, param) | _byte(data, param + 1) << 8))
                links.append((param, "wle", param + 4, todo[-1]))
            at = param + size
        if at > begin:
            spans.append((begin, at))
    return spans, voices


def song_layout(data: bytes, start: int) -> Layout:
    """Layout of the song whose header is at `start`."""
    voice_offset, fm, psg = _word(data, start), _byte(data, start + 2), _byte(data, start + 3)
    if fm + psg == 0:
        raise MucomError(f"song at {start:06X} has no channels")
    spans, voices, at = [(start, start + 4 + 3 * fm + 4 * psg)], set(), start + 4
    links = []
    for index in range(fm + psg):
        track = start + _word(data, at, signed=True)
        links.append((at, "w", start, track))
        found, used = read_track(data, track, index >= fm, links)
        spans += found
        voices |= used
        at += 3 if index < fm else 4
    count = max(voices) + 1 if voices else 0
    if count:
        spans.append((start + voice_offset, start + voice_offset + VOICE_SIZE * count))
        links.append((start, "w", start, start + voice_offset))
    return Layout(start, fm + psg, count, sorted(spans), links)


def effect_layout(data: bytes, start: int) -> Layout:
    """Layout of the sound effect whose header is at `start`."""
    voice_offset = _word(data, start, signed=True)
    channel = _byte(data, start + 3)
    spans = [(start, start + 6)]
    track = start + _word(data, start + 4, signed=True)
    links = [(start + 4, "w", start, track)]
    found, voices = read_track(data, track, bool(channel & 0x80), links)
    spans += found
    count = max(voices) + 1 if voices else 0
    if count:
        spans.append((start + voice_offset, start + voice_offset + VOICE_SIZE * count))
        links.append((start, "w", start, start + voice_offset))
    return Layout(start, 1, count, sorted(spans), links)


FORMATS = {"mucom-68000-song": song_layout, "mucom-68000-effect": effect_layout}
