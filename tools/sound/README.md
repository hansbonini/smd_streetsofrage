# Sound driver tools

Detection, extraction and data parsing for Mega Drive sound drivers, built on
the driver documents in `docs/sound_drivers`.

| Module | Role |
|---|---|
| `driver_db.py` | `detect_drivers`, `find_driver_by_signature`, `best_hits`; reads every driver document: known games, byte signatures (with or without backticks, with labels), the signature's offset inside the driver, documented ROM offsets and driver size |
| `scanner.py` | Signature search (`scan_rom`); 68000 code that points an address register at Z80 RAM (`$A00000`) or requests the Z80 bus (`$A11100`) |
| `extract.py` | `trace_upload` decodes an upload loop and tracks `LEA`/`MOVEA`/`MOVE`/`MOVEQ` to find source and size, following callers when they are arguments; `capture_z80_image` runs the ROM in the emulator and rebuilds Z80 RAM from the 68000 writes, then `locate_in_rom` finds it |
| `analyze.py` | Z80 blob analysis by recursive sweep: code ranges, call targets, indirect jumps, data references, code/data sections, strings; `analyze_rom` runs everything for one ROM |
| `smps.py` | Sonic 1 style SMPS 68k songs: header, channels, every track event, jump/loop/call targets, and a header scanner |
| `mucom68k.py` | MUCOM 68000 (Yuzo Koshiro) songs and sound effects: `song_layout`/`effect_layout` follow every track (loops, loop exits, jumps) and the voices it selects and return the parts (`Layout.spans`); `FORMATS` maps the format names `mucom-68000-song`/`mucom-68000-effect` to them |
| `mucom68k_mml.py` | MUCOM 68000 songs and effects as MML text and back: `decompile_mml`, `compile_mml`, `section_offsets` (see MML) |
| `mucom68k_dac.py` | DAC samples of the MUCOM 68000 Z80 player: `read_bank`, `decode_sample`, `encode_sample`, `rebuild_bank`, `sample_rate` (see DAC samples) |
| `vgm.py` | VGM 1.50 writer (correct header, GD3 tag, loop point, compact waits) and a reader that validates the stream against the header |

## CLI

```
python -m tools.sound.cli scan      --rom GAME.bin
python -m tools.sound.cli match     --rom GAME.bin
python -m tools.sound.cli analyze   --rom GAME.bin [--dynamic --frames 120]
python -m tools.sound.cli extract   --rom GAME.bin --out blobs/
python -m tools.sound.cli z80-image --rom GAME.bin --out z80.bin
python -m tools.sound.cli deep      --rom GAME.bin --offset 0x32FBC --size 0x1C6B
python -m tools.sound.cli smps      --rom GAME.bin --offset 0x745DC
python -m tools.sound.cli smps-scan --rom GAME.bin
python -m tools.sound.cli vgm-info  SONG.vgm
python -m tools.sound.cli selftest
```

## SMPS

The parser implements the Sonic 1 driver as written: bytes `$00-$7F` are
durations, `$80` is a rest, `$81-$DF` notes (on the DAC channel the note byte
selects a sample), `$E0-$F9` coordination flags with the parameter counts of
`CoordFlag`. Jump, loop and call pointers are `target - pointer - 1`. On Sonic
1 (W) REV01 the scanner finds the nineteen songs of `MusicIndex` and nothing
else.

## MML

`decompile_mml(data, "song" or "effect")` writes a text that `compile_mml` turns
back into the same bytes. `;` starts a comment.

```
#song                       ; or #effect
#track FM1 a4               ; FM1-FM5, DAC, PSG1-PSG3, in header order; a attenuation
#track PSG1 a0 e0           ; e envelope, PSG only
[FM1]                       ; the tracks, in the order they are stored
@2 v17 o4 l12 c d+ e24 r12 > c [ g / a ]4 L f & f
[voices]
@0 alg 4 fb 7               ; then one line per operator, 1 to 4
   31, 10, 14,  8, 15, 23,  2,  0,  0,  1     ; AR DR SR RR SL TL KS ML DT AM
```

| Text | Byte | Meaning |
|---|---|---|
| `c d+ e- f#` + length | `$01-$7F`, note | a note; lengths are driver ticks (`c24`), or the last `l`. Longer than 127: split and tied |
| `r` + length | `$81-$EF` | rest; longer than 111: split |
| `o4`, `>`, `<`, `l12` | none | octave (0-7; `o4 c` is middle C on FM), one up, one down, default length. They follow the text, not the loops |
| `@n` | `$F0` | voice (FM) or envelope (PSG) |
| `sNN` | `$F0` | DAC channel: the sample number the notes play |
| `v17`, `v+2`, `v-3` | `$F1`, `$FB` | volume, relative volume |
| `D-10`, `D-10,+` | `$F2` | detune; `,+` adds to the one in use |
| `q3` | `$F3` | gate: ticks before the end where the note is released |
| `M8,1,-40,250` | `$F4` | LFO: delay, speed, step, depth; `MF0`/`MF1` off/on; `MD` `MS` `MA` `MP` set one |
| `[ ... / ... ]n` | `$F5`, `$FE`, `$F6` | play n times; the last time leaves at `/`. `]n,m`: m is a byte the driver never reads |
| `S$a,$b,$c,$d`, `w1` | `$F7` | channel 3 operator detune (FM), noise (PSG) |
| `p3` | `$F8` | pan |
| `y$reg,$value` | `$FA` | YM2612 register |
| `H4,2,3` | `$FC` | LFO register, AMS/FMS |
| `&` | `$FD` | tie: the next note does not start again |
| `L` | `$FF` | loop point: the track jumps here at its end. Without it the track ends |
| `{$F9,$00}` | any | bytes as they are |

The attenuation of a `#track` is added to the level of every note of the channel
(total level of the carriers on FM, 0.75 dB a step; attenuation on PSG, 2 dB a
step): larger is quieter. It does not change the pitch.

`[raw]` holds bytes no track reaches. `#voices elsewhere` is an effect that uses
another one's voices. Tracks of two channels with one offset are one section:
`[FM1 FM2]`. Errors name the line.

Checked on one game: all 16 songs and 48 effects compile back to the same bytes,
and with 545 loops written out (other bytes, same music) the game writes the same
values to the sound chips.

## DAC samples

The player's samples are not PCM. A sample starts with 16 bytes: a repeat count
and 15 deltas; then each nibble adds its delta to the 8-bit DAC value (from
`$80`), and nibble 0 adds the last one again, as many times as the repeat count.
`sample_rate(pitch, banked)` is the measured rate: 216 + 13 x pitch Z80 cycles a
value, 6 more through the ROM window. `encode_sample` keeps the sample's deltas
and finds the closest path; it uses the repeat only when asked, because the player
takes longer over it and the pitch drops.

## Measured results

| Check | Result |
|---|---|
| Documents with a parsed signature | 138 of 141 (the other three state that no verified signature exists) |
| Static upload tracing, first 60 `.gen` ROMs | 25 of 56 ROMs with a Z80 RAM pointer give a driver-sized blob |
| Dynamic capture | Aah! Harimanada: driver found in ROM at `$32FBC`; Sonic 1: compressed driver captured and matched to `smps-68k-type1b` |

## MUCOM 68000

The parser follows the 68000 driver's own readers (see the driver document):
`$00` ends a track, `$01-$7F` is a duration and a note byte, `$81-$EF` a rest,
`$F0-$FF` a command from the FM or the PSG set (bit 7 of the channel id).
Loop offsets are little-endian, the `$FF` jump is big-endian and ends the
linear reading. A song or effect is returned as its parts, not as one range:
effects share voice tables, so the caller decides which parts a region owns.
On Streets of Rage REV00 all 16 distinct songs and 48 effects parse, and each
ends where the next one begins (or one alignment byte before).

## Limits

- SMPS: only the Sonic 1 68k variant. Z80 SMPS (absolute little-endian
  pointers) and the Flicky / pre-SMPS command sets use other flag tables and
  are not parsed.
- Static tracing does not follow decompressors; drivers stored compressed are
  found only by `z80-image` / `analyze --dynamic`, which need the emulator core.
- A signature hit names a documented driver family; it does not prove the
  exact revision.
- The VGM writer records register writes it is given; it does not log a
  running game.

## Tests

```
python -m unittest discover -s tools/sound -p "test_*.py" -v
```

Driver document parsing, SMPS pointers and scanning (plus the Sonic 1
`MusicIndex` check when that ROM is present), VGM round trip and validation,
upload tracing (local and through a caller), ROM location and blob analysis.
