# [SMD] Streets of Rage [![build](../../actions/workflows/build.yml/badge.svg)](../../actions/workflows/build.yml)

![Static Badge](https://img.shields.io/badge/assembly-68k?label=68k&labelColor=ff0000&color=000000) ![Static Badge](https://img.shields.io/badge/assembly-z80?label=z80&labelColor=0000FF&color=000000) ![Python](https://img.shields.io/badge/python-3.13-3776AB.svg?flat&logo=python&logoColor=white)

This is a disassembly of Streets of Rage / Bare Knuckle for Sega Genesis / Sega Mega Drive

It builds the following roms:
| Rom Filename | SHA-1 |
| ------------ | ----- |
| Streets of Rage (JUE) (REV 00) [!] | `3D74DBC81F3472A5BDE45BF265E636A72A314667` |

The rom is not included: you need your own dump.

## Requirements

- Python 3.13
- Windows x64 for the commands that run the emulator (`evidence`, `shift`)

```
python -m pip install -r requirements.txt
```

Copy your dump to `rom/streets-of-rage.bin`. Any image with another SHA-1 is refused.
Run every command below from this folder.

## Disassembling

The code is already in `src/`. The graphics and the other binaries are not:
extract them from your dump once after cloning.

```
python -m tools.project.cli generate . rom/streets-of-rage.bin
```

| Folder | Content | Format |
| ------ | ------- | ------ |
| `src/code/` | 68000 code, one routine per file | `.asm` |
| `gfx/` | tiles | `.png` |
| `pal/` | palettes | `.asm` |
| `spr/` | sprite mappings | `.asm` |
| `tilemaps/` | tilemaps and stage layouts | `.bin` |
| `audio/` | songs and effects; DAC samples | `.mml`; `.wav` |
| `data/` | every other binary region | `.bin` |

Files you have edited are kept when you run `generate` again. `data/`, `gfx/`, `pal/`, `spr/`, `tilemaps/` and `audio/`
are ignored by git: keep a copy of what you change there.

### From the rom alone

To redo the whole disassembly:

1. Delete `src/` and, in `project.yaml`, everything from the line
   `# Generated below` to the end. The part above it is written by hand: what was
   learned from the code. Names and comments you added to `src/` are lost, so keep a copy first.
2. Run the steps in order:

```
python -m tools.project.cli inputs .
python -m tools.project.cli evidence . rom/streets-of-rage.bin
python -m tools.project.cli recon . rom/streets-of-rage.bin
python -m tools.project.cli generate . rom/streets-of-rage.bin
```

| Step | What it does |
| ---- | ------------ |
| `inputs` | writes the controller inputs of each test run to `evidence/inputs/` |
| `evidence` | plays them in the emulator and logs which bytes run as code or are read as data |
| `recon` | follows the code from those logs and maps the whole rom in `project.yaml` |
| `generate` | writes `src/` and the folders above |

`evidence` replays 150000 frames and takes hours; the recorded
logs are already in `evidence/cdl/`, so skip it unless you change a scenario.

## Building manually

```
python -m tools.project.cli build . rom/streets-of-rage.bin
```

It assembles `src/main.asm`, repairs the header checksum and compares the result
with your dump. With nothing edited it prints `MATCH` and writes
`build/streets-of-rage.bin`.

Edit a file, for example `gfx/Nem_01D81A.png`, and run the same command: it is
converted and compressed again as needed, and the rom is written to
`build/streets-of-rage-mod.bin`.

To check that the comparison works, `--negative` changes one instruction in a copy
and requires the build to fail:

```
python -m tools.project.cli build . rom/streets-of-rage.bin --negative
```

Check that nothing depends on a fixed address: insert bytes and compare picture
and sound with the original in the emulator (about three minutes):

```
python -m tools.project.cli shift . rom/streets-of-rage.bin --at 0x200:2 --at 0x40000:2
```

## Tests
| Region | Version | Genesis Plus Gx |
| ------ | ------- | --------------- |
| JUE    | REV00   | ![Genesis Plus Gx running build](./screenshots/genesisplusgx.gif) |

## Documentation

- [The project file and the commands](./tools/project/README.md)
- The compression formats: [Kosinski](./docs/codecs/lz/kosinski.md), [Nemesis](./docs/codecs/huffman/nemesis.md) and [Enigma](./docs/codecs/delta/enigma.md)
- [The sound driver](./docs/sound_drivers/mucom-68000.md) and [its MML](./tools/sound/README.md)

`tools/` is a copy with only what this project uses: changes are made in the
repository of the tools, not here.
