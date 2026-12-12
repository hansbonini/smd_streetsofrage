---
title: kosinski
aliases: [kosinski, Kosinski]
tags: [sega, mega-drive, codec, lz, compression, decompression]
developer: Sega
---

# kosinski

Kosinski LZ uses a 16-bit little-endian descriptor word, consumed least-significant bit first. Used in Sega Mega Drive/Genesis titles for general data compression.

## Stream layout

There is no output-size header; the stream ends with a special long-reference token.

The descriptor stream consists of 16-bit little-endian words, consumed least-significant bit first:

- **Control bit = 1**: emit one literal byte copied from the input stream.

- **Control bits = 0, 1** (read LSB first, so bit pattern `10`): full back-reference. Read two bytes:
  - **Distance**: a signed 13-bit displacement formed from the low byte and the upper five bits of the high byte (`((hi & 0xF8) << 5) | lo`), interpreted as a two's complement negative offset from the current output position. Distance range: 1–8192 bytes back (a field of zero is 8192).
  - **Length**: the low three bits of the high byte.
    - If zero: read an extra byte. Value 0 terminates the stream; value 1 emits no output (no-op); otherwise the value plus one gives the match length.
    - If non-zero (1–7): match length = value + 2 (3–9 bytes).

- **Control bits = 0, 0** (read LSB first, so bit pattern `00`): short back-reference. Read two more control bits for a length of 2–5 bytes, then a signed 8-bit backward displacement.

- **Overlap and bounds**: back-references copy from output history and may overlap. Source positions before the start of output emit zero bytes.

Descriptor words and literal/back-reference data share the sequential input stream; no separate payload boundary is declared.

- **Descriptor timing**: the next descriptor word is read as soon as the 16th bit of the current one is taken (the `DBF D4` that follows every `LSR.W #1,D5` falls through and reloads `D5`), before the data bytes of the command that bit belongs to. A literal selected by the 16th bit therefore follows the next descriptor word, and when the end marker's last bit is the 16th bit of a word, one more descriptor word is read after it: that word is part of the stream.

## Distinguishing features

- **No size field**: the end marker (full back-reference with count byte 0) is the only terminator; count byte 1 is a no-op.
- **Window**: no preset window; output history only, positions before the output start read as zero.
- **Descriptor handling**: 16-bit words, little-endian, least-significant bit first, reloaded eagerly after their 16th bit. Kosinski+ uses 8-bit descriptors, most-significant bit first, loaded only when the next bit is needed; a Kosinski stream read with lazy reloading desynchronises at the first word whose 16th bit carries data.
- **Output target**: a RAM buffer through `A1`; no VRAM writes in the routine.

## Byte signature

Word-aligned, 64 bytes, taken from `16 Ton (SN) (J) [!].gen` at `0x20252` (the routine entry):

```text
55 8F 1F 58 00 01 1E 98 3A 17 78 0F E2 4D 40 C6 51 CC 00 0C 1F 58 00 01 1E 98 3A 17 78 0F 44 C6
64 04 12 D8 60 E6 76 00 E2 4D 40 C6 51 CC 00 0C 1F 58 00 01 1E 98 3A 17 78 0F 44 C6 65 2C E2 4D
```

## Assembly routine

Sega's Kosinski decoder (16 Ton). The 16-bit descriptor field is read little-endian from the stream (`MOVE.B (A0)+,1(A7)` / `MOVE.B (A0)+,(A7)`) and consumed LSB first.

| Field | Value |
|---|---|
| ROM | `16 Ton (SN) (J) [!].gen` |
| Entry point | `0x20252` |
| Code range | `0x20252`-`0x202F1` |

```asm
00020252: 558F  SUBQ.L   #$02,A7
00020254: 1F58  MOVE.B   (A0)+,$0001(A7)
00020258: 1E98  MOVE.B   (A0)+,(A7)
0002025A: 3A17  MOVE.W   (A7),D5
0002025C: 780F  MOVEQ.L  #$0F,D4
0002025E: E24D  LSR.W    #$01,D5
00020260: 40C6  MOVE.W   SR,D6
00020262: 51CC  DBF      D4,$00020270
00020266: 1F58  MOVE.B   (A0)+,$0001(A7)
0002026A: 1E98  MOVE.B   (A0)+,(A7)
0002026C: 3A17  MOVE.W   (A7),D5
0002026E: 780F  MOVEQ.L  #$0F,D4
00020270: 44C6  MOVE.W   D6,CCR
00020272: 6404  BCC.S    $00020278
00020274: 12D8  MOVE.B   (A0)+,(A1)+
00020276: 60E6  BRA.S    $0002025E
00020278: 7600  MOVEQ.L  #$00,D3
0002027A: E24D  LSR.W    #$01,D5
0002027C: 40C6  MOVE.W   SR,D6
0002027E: 51CC  DBF      D4,$0002028C
00020282: 1F58  MOVE.B   (A0)+,$0001(A7)
00020286: 1E98  MOVE.B   (A0)+,(A7)
00020288: 3A17  MOVE.W   (A7),D5
0002028A: 780F  MOVEQ.L  #$0F,D4
0002028C: 44C6  MOVE.W   D6,CCR
0002028E: 652C  BCS.S    $000202BC
00020290: E24D  LSR.W    #$01,D5
00020292: 51CC  DBF      D4,$000202A0
00020296: 1F58  MOVE.B   (A0)+,$0001(A7)
0002029A: 1E98  MOVE.B   (A0)+,(A7)
0002029C: 3A17  MOVE.W   (A7),D5
0002029E: 780F  MOVEQ.L  #$0F,D4
000202A0: E353  ROXL.W   #$01,D3
000202A2: E24D  LSR.W    #$01,D5
000202A4: 51CC  DBF      D4,$000202B2
000202A8: 1F58  MOVE.B   (A0)+,$0001(A7)
000202AC: 1E98  MOVE.B   (A0)+,(A7)
000202AE: 3A17  MOVE.W   (A7),D5
000202B0: 780F  MOVEQ.L  #$0F,D4
000202B2: E353  ROXL.W   #$01,D3
000202B4: 5243  ADDQ.W   #$0001,D3
000202B6: 74FF  MOVEQ.L  #$FF,D2
000202B8: 1418  MOVE.B   (A0)+,D2
000202BA: 6016  BRA.S    $000202D2
000202BC: 1018  MOVE.B   (A0)+,D0
000202BE: 1218  MOVE.B   (A0)+,D1
000202C0: 74FF  MOVEQ.L  #$FF,D2
000202C2: 1401  MOVE.B   D1,D2
000202C4: EB4A  LSL.W    #$05,D2
000202C6: 1400  MOVE.B   D0,D2
000202C8: 0241  ANDI.W   #$0007,D1
000202CC: 6710  BEQ.S    $000202DE
000202CE: 1601  MOVE.B   D1,D3
000202D0: 5243  ADDQ.W   #$0001,D3
000202D2: 1031  MOVE.B   $00(A1,D2.W),D0
000202D6: 12C0  MOVE.B   D0,(A1)+
000202D8: 51CB  DBF      D3,$000202D2
000202DC: 6080  BRA.S    $0002025E
000202DE: 1218  MOVE.B   (A0)+,D1
000202E0: 670C  BEQ.S    $000202EE
000202E2: 0C01  CMPI.B   #$01,D1
000202E6: 6700  BEQ.W    $0002025E
000202EA: 1601  MOVE.B   D1,D3
000202EC: 60E4  BRA.S    $000202D2
000202EE: 548F  ADDQ.L   #$02,A7
000202F0: 4E75  RTS
```

## Games

### Compatible games

Known compatible titles: 6-Pak, Arcade Legends Sega Mega Drive, Ayrton Senna's Super Monaco GP II, Bare Knuckle - Ikari no Tekken, Battletoads, Mega Games 2, Mega Games 3, Mega Games 6, Mega Games 6 Vol. 2, Mega Games 6 Vol. 3, Phantasy Star IV, Phantom 2040, QuackShot Starring Donald Duck, Sailor Moon, Sega CD BIOS, Shinobi III - Return of the Ninja Master, Sonic & Knuckles, Sonic Classic Heroes, Sonic Compilation ~ Sonic Classics, Sonic The Hedgehog, Sonic The Hedgehog 2, Sonic The Hedgehog 3, Sonic 3D, Sonic 4 in 1 (Natsumi), Streets of Rage 3, The Disney Collection, Virtua Racing, World of Illusion Starring Mickey Mouse and Donald Duck

### Signature matches

40 hit(s) across 35 ROM file(s) of 972 scanned:

- `16 Ton (SN) (J) [!].gen` at `0x20252`
- `[SegaNet] Aworg (Japan).md` at `0x20130`
- `Ayrton Senna's Super Monaco GP II (U) [!].gen` at `0xCB7E`
- `Bare Knuckle III (J) [T-ENG].bin` at `0x2830`
- `Battletoads (W) [!].gen` at `0x26392`
- `Bishoujo Senshi Sailor Moon (J) [!].gen` at `0x2D62`
- `Disney Collection - Castle of Illusion & Quack Shot (E) [!].gen` at `0x8235A`
- `Doki Doki Penguin Land MD (SN) (J) [!].gen` at `0x20314`
- `Flux for Mega-CD (E) [!].gen` at `0x162C`
- `Genesis 6-Pak (U) [!].gen` at `0x18854E`
- `Genesis 6-Pak (U) [!].gen` at `0x281858`
- `J. League Pro Striker - Perfect Edition (J) [c][!].gen` at `0x576C`
- `J. League Pro Striker 2 (J) [!].gen` at `0x863A`
- `J. League Pro Striker Final Stage (J) [c][!].gen` at `0x1A2E`
- `Mega Games 10 (Brazil).bin` at `0x18854E`
- `Mega Games 10 (Brazil).bin` at `0x281858`
- `Mega Games 2 (E) [!].gen` at `0xC22`
- `Mega Games 2 (E) [!].gen` at `0x88592`
- `Mega Games 3 (E) [!].gen` at `0x180AE0`
- `Mega Games 6 (Vol 1) (E) [!].gen` at `0x18854E`
- `Mega Games 6 (Vol 3) (E) [!].gen` at `0x101858`
- `Mega Games 6 (Vol 3) (E) [!].gen` at `0x18854E`
- `Phantasy Star - The End of the Millenium (BR) (ORIG) [!] (MadDentist).gen` at `0x41CD8`
- `Phantasy Star - The End of the Millenium (U) [!].gen` at `0x41BEA`
- `Phantom 2040 (U) [!].gen` at `0x36F3C`
- `Quack Shot Starring Donald Duck (W) (REV01) [!].gen` at `0x24F2`
- `Shinobi III - Return of the Ninja Master (U) [!].gen` at `0x3FE2`
- `Sonic and Knuckles (W) [!].gen` at `0x1A32`
- `Sonic Classics (Compilation) (UE) (REV01) [!].gen` at `0x18F8`
- `Sonic Classics (Compilation) (UE) (REV01) [!].gen` at `0x201858`
- ... and 10 more match(es).
