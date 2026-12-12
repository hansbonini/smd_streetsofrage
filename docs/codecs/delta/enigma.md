---
title: enigma
aliases: [enigma, Enigma compression]
tags: [sega, mega-drive, codec, mixed, compression, decompression]
developer: Enigma
---

# enigma

A word-oriented block codec for VDP map data, combining incremental values, a literal word, and inline bit-packed values.

## Stream layout

The stream begins at byte 0:

- **Byte 0**: inline bit count.
- **Byte 1**: render-flags mask.
- **Bytes 2–3** (big-endian): initial increment word.
- **Bytes 4–5** (big-endian): initial literal word.
- **Descriptor bytes** (from byte 6): consumed MSB first. Each command selects a repeat count and operation:
  - `0`: emit the increment word `count` times, incrementing after each write.
  - `1`: emit the literal word `count` times.
  - `2`: read an inline value and emit it repeatedly.
  - `3`: read an inline value and emit it while incrementing.
  - `4`: read an inline value and emit it while decrementing.
  - `5`: read a fresh inline value for each output.
- Action five with count 16 is the end marker.

Inline values consume the declared number of bits for a tile index and up to five render-flag bits, placed in the high bits of a 16-bit word. Output is emitted as big-endian words.

- **Base word**: the caller passes a base word in `D0` (only the low word is used, `MOVEA.W D0,A3`). It is added to the increment word and the literal word when the header is read. An inline value starts from the base: its flag bits are applied as `OR $8000` (priority), `ADD $4000` and `ADD $2000` (palette line), `OR $1000` and `OR $0800` (vertical and horizontal flip), then the tile index is added. With a base of zero this is the plain flags-and-index word.
- **No index bits**: with an inline bit count of 0 the routine masks with the word before its mask table, which is the `BRA.S` opcode `$60D8`. The tile index is then not zero: it is what the 16-bit window in `D5` still holds of the bits already read, ANDed with `$60D8` (in practice bits 3, 4, 6 and 7). An encoder should declare at least one index bit.
- **End of stream**: after the end marker the routine steps `A0` back over the descriptor bytes it had already fetched and then rounds `A0` up to an even address, so the source pointer it returns can be one byte past the end of the stream.

## Distinguishing features

- **No size field**: the end marker (action five, count 16) is the only terminator.
- **Window**: none; the output depends only on the header words, the base word and the stream.
- **Flag handling**: five optional render-flag bits per inline value, selected by the header mask; palette bits are added to the base and the other flags are ORed, so a base with palette or flag bits set changes how inline values combine.
- **Output target**: a RAM buffer through `A1` (big-endian words); the caller's `A1` is restored on return. The base tile in `D0` makes the same stream serve several VRAM positions.
- **Source pointer**: returned word-aligned (see End of stream).

## Byte signature

Word-aligned, 26 bytes, taken from `Alien Storm (W) [!].gen` at `0x11CC` (inside the routine that starts at `0x11AC`):

```text
70 07 3E 06 9E 40 32 05 EE 69 02 41 00 7F 34 01 0C 41 00 40 64 04 70 06 E2 4A
```

## Assembly routine

Enigma tilemap decoder. `D0` supplies the base tile added to every emitted word; the header bytes set the inline-bit width and the incrementing/fixed render-flag words. Commands are dispatched through the `BRA.S` table at `0x1242`, and the `0x12FA` mask table provides the `(1 << n) - 1` masks used when extracting inline fields.

| Field | Value |
|---|---|
| ROM | `Alien Storm (W) [!].gen` |
| Entry point | `0x11AC` |
| Code range | `0x11AC`-`0x1329` |
| Embedded data | `0x12FA`-`0x1319` (32 bytes) |

Embedded data is shown as `;` comment lines with its raw bytes.

```asm
000011AC: 48E7  MOVEM.L  D0-D7/A1-A5,-(A7)
000011B0: 3640  MOVEA.W  D0,A3
000011B2: 1018  MOVE.B   (A0)+,D0
000011B4: 4880  EXT.W    D0
000011B6: 3A40  MOVEA.W  D0,A5
000011B8: 1818  MOVE.B   (A0)+,D4
000011BA: E70C  LSL.B    #$03,D4
000011BC: 3458  MOVEA.W  (A0)+,A2
000011BE: D4CB  ADDA.W   A3,A2
000011C0: 3858  MOVEA.W  (A0)+,A4
000011C2: D8CB  ADDA.W   A3,A4
000011C4: 1A18  MOVE.B   (A0)+,D5
000011C6: E145  ASL.W    #$08,D5
000011C8: 1A18  MOVE.B   (A0)+,D5
000011CA: 7C10  MOVEQ.L  #$10,D6
000011CC: 7007  MOVEQ.L  #$07,D0
000011CE: 3E06  MOVE.W   D6,D7
000011D0: 9E40  SUB.W    D0,D7
000011D2: 3205  MOVE.W   D5,D1
000011D4: EE69  LSR.W    D7,D1
000011D6: 0241  ANDI.W   #$007F,D1
000011DA: 3401  MOVE.W   D1,D2
000011DC: 0C41  CMPI.W   #$0040,D1
000011E0: 6404  BCC.S    $000011E6
000011E2: 7006  MOVEQ.L  #$06,D0
000011E4: E24A  LSR.W    #$01,D2
000011E6: 4EBA  JSR      $0000131A(PC)
000011EA: 0242  ANDI.W   #$000F,D2
000011EE: E849  LSR.W    #$04,D1
000011F0: D241  ADD.W    D1,D1
000011F2: 4EFB  JMP      $00001242(PC,D1.W)
000011F6: 32CA  MOVE.W   A2,(A1)+
000011F8: 524A  ADDQ.W   #$0001,A2
000011FA: 51CA  DBF      D2,$000011F6
000011FE: 60CC  BRA.S    $000011CC
00001200: 32CC  MOVE.W   A4,(A1)+
00001202: 51CA  DBF      D2,$00001200
00001206: 60C4  BRA.S    $000011CC
00001208: 4EBA  JSR      $0000126A(PC)
0000120C: 32C1  MOVE.W   D1,(A1)+
0000120E: 51CA  DBF      D2,$0000120C
00001212: 60B8  BRA.S    $000011CC
00001214: 4EBA  JSR      $0000126A(PC)
00001218: 32C1  MOVE.W   D1,(A1)+
0000121A: 5241  ADDQ.W   #$0001,D1
0000121C: 51CA  DBF      D2,$00001218
00001220: 60AA  BRA.S    $000011CC
00001222: 4EBA  JSR      $0000126A(PC)
00001226: 32C1  MOVE.W   D1,(A1)+
00001228: 5341  SUBQ.W   #$0001,D1
0000122A: 51CA  DBF      D2,$00001226
0000122E: 609C  BRA.S    $000011CC
00001230: 0C42  CMPI.W   #$000F,D2
00001234: 671C  BEQ.S    $00001252
00001236: 4EBA  JSR      $0000126A(PC)
0000123A: 32C1  MOVE.W   D1,(A1)+
0000123C: 51CA  DBF      D2,$00001236
00001240: 608A  BRA.S    $000011CC
00001242: 60B2  BRA.S    $000011F6
00001244: 60B0  BRA.S    $000011F6
00001246: 60B8  BRA.S    $00001200
00001248: 60B6  BRA.S    $00001200
0000124A: 60BC  BRA.S    $00001208
0000124C: 60C6  BRA.S    $00001214
0000124E: 60D2  BRA.S    $00001222
00001250: 60DE  BRA.S    $00001230
00001252: 5348  SUBQ.W   #$0001,A0
00001254: 0C46  CMPI.W   #$0010,D6
00001258: 6602  BNE.S    $0000125C
0000125A: 5348  SUBQ.W   #$0001,A0
0000125C: 3008  MOVE.W   A0,D0
0000125E: E248  LSR.W    #$01,D0
00001260: 6402  BCC.S    $00001264
00001262: 5248  ADDQ.W   #$0001,A0
00001264: 4CDF  MOVEM.L  (A7)+,D0-D7/A1-A5
00001268: 4E75  RTS
0000126A: 360B  MOVE.W   A3,D3
0000126C: 1204  MOVE.B   D4,D1
0000126E: D201  ADD.B    D1,D1
00001270: 640A  BCC.S    $0000127C
00001272: 5346  SUBQ.W   #$0001,D6
00001274: 0D05  BTST.L   D6,D5
00001276: 6704  BEQ.S    $0000127C
00001278: 0043  ORI.W    #$8000,D3
0000127C: D201  ADD.B    D1,D1
0000127E: 640A  BCC.S    $0000128A
00001280: 5346  SUBQ.W   #$0001,D6
00001282: 0D05  BTST.L   D6,D5
00001284: 6704  BEQ.S    $0000128A
00001286: 0643  ADDI.W   #$4000,D3
0000128A: D201  ADD.B    D1,D1
0000128C: 640A  BCC.S    $00001298
0000128E: 5346  SUBQ.W   #$0001,D6
00001290: 0D05  BTST.L   D6,D5
00001292: 6704  BEQ.S    $00001298
00001294: 0643  ADDI.W   #$2000,D3
00001298: D201  ADD.B    D1,D1
0000129A: 640A  BCC.S    $000012A6
0000129C: 5346  SUBQ.W   #$0001,D6
0000129E: 0D05  BTST.L   D6,D5
000012A0: 6704  BEQ.S    $000012A6
000012A2: 0043  ORI.W    #$1000,D3
000012A6: D201  ADD.B    D1,D1
000012A8: 640A  BCC.S    $000012B4
000012AA: 5346  SUBQ.W   #$0001,D6
000012AC: 0D05  BTST.L   D6,D5
000012AE: 6704  BEQ.S    $000012B4
000012B0: 0043  ORI.W    #$0800,D3
000012B4: 3205  MOVE.W   D5,D1
000012B6: 3E06  MOVE.W   D6,D7
000012B8: 9E4D  SUB.W    A5,D7
000012BA: 6428  BCC.S    $000012E4
000012BC: 3C07  MOVE.W   D7,D6
000012BE: 0646  ADDI.W   #$0010,D6
000012C2: 4447  NEG.W    D7
000012C4: EF69  LSL.W    D7,D1
000012C6: 1A10  MOVE.B   (A0),D5
000012C8: EF3D  ROL.B    D7,D5
000012CA: DE47  ADD.W    D7,D7
000012CC: CA7B  AND.W    $000012F8(PC,D7.W),D5
000012D0: D245  ADD.W    D5,D1
000012D2: 300D  MOVE.W   A5,D0
000012D4: D040  ADD.W    D0,D0
000012D6: C27B  AND.W    $000012F8(PC,D0.W),D1
000012DA: D243  ADD.W    D3,D1
000012DC: 1A18  MOVE.B   (A0)+,D5
000012DE: E14D  LSL.W    #$08,D5
000012E0: 1A18  MOVE.B   (A0)+,D5
000012E2: 4E75  RTS
000012E4: 6710  BEQ.S    $000012F6
000012E6: EE69  LSR.W    D7,D1
000012E8: 300D  MOVE.W   A5,D0
000012EA: D040  ADD.W    D0,D0
000012EC: C27B  AND.W    $000012F8(PC,D0.W),D1
000012F0: D243  ADD.W    D3,D1
000012F2: 300D  MOVE.W   A5,D0
000012F4: 6024  BRA.S    $0000131A
000012F6: 7C10  MOVEQ.L  #$10,D6
000012F8: 60D8  BRA.S    $000012D2
; 000012FA-00001319: data (32 bytes, not reached by the code flow)
;   00 01 00 03 00 07 00 0F 00 1F 00 3F 00 7F 00 FF
;   01 FF 03 FF 07 FF 0F FF 1F FF 3F FF 7F FF FF FF
0000131A: 9C40  SUB.W    D0,D6
0000131C: 0C46  CMPI.W   #$0009,D6
00001320: 6406  BCC.S    $00001328
00001322: 5046  ADDQ.W   #$0008,D6
00001324: E145  ASL.W    #$08,D5
00001326: 1A18  MOVE.B   (A0)+,D5
00001328: 4E75  RTS
```

## Games

### Compatible games

Known compatible titles: 6-Pak, Alex Kidd in the Enchanted Castle (via rlesegard combo), Alien Storm, Arcade Legends Sega Mega Drive, ATP Tour Championship Tennis, Ayrton Senna's Super Monaco GP II, Bare Knuckle - Ikari no Tekken, Castle of Illusion Starring Mickey Mouse, Columns, Dr. Robotnik's Mean Bean Machine, ESWAT - City under Siege, Golden Axe, Kid Chameleon, Mega Games 2, Mega Games 3, Mega Games 6, Mega Games 6 Vol. 2, Mega Games 6 Vol. 3, Mighty Morphin Power Rangers - The Movie, Phantasy Star IV, QuackShot Starring Donald Duck, Sega CD BIOS, Sega Sports 1, Senjou no Ookami II ~ Mercs, Sonic & Knuckles, Sonic Classic Heroes, Sonic Compilation ~ Sonic Classics, Sonic The Hedgehog, Sonic The Hedgehog 2, Sonic The Hedgehog 3, Sonic 3D, Sonic 4 in 1 (Natsumi), Sports Talk Baseball, Streets of Rage 3, Strider, Super Mario Bros. (Unl), Super Monaco GP, The Disney Collection, Virtua Racing, Wimbledon Championship Tennis, World of Illusion Starring Mickey Mouse and Donald Duck, Wrestle War

### Signature matches

77 hit(s) across 46 ROM file(s) of 972 scanned:

- `Alien Storm (W) [!].gen` at `0x11CC`
- `ATP Tour Championship Tennis (U) [!].gen` at `0x1330`
- `Ayrton Senna's Super Monaco GP II (U) [!].gen` at `0xCC4E`
- `Bare Knuckle III (J) [T-ENG].bin` at `0x2584`
- `Castle of Illusion Starring Mickey Mouse (UE) [!].gen` at `0x7FD0E`
- `Chou Yakyuu Miracle Nine (J) [!].gen` at `0x13EA`
- `Classic Collection (UE) [!].gen` at `0x1E17FA`
- `Columns (W) (REV00) [!].gen` at `0x4BDE`
- `Disney Collection - Castle of Illusion & Quack Shot (E) [!].gen` at `0x60DF4`
- `Disney Collection - Castle of Illusion & Quack Shot (E) [!].gen` at `0x7FD0E`
- `Disney Collection - Castle of Illusion & Quack Shot (E) [!].gen` at `0x821FC`
- `Dr. Robotnik's Mean Bean Machine (U) [!].gen` at `0x23A28`
- `ESWAT Cyber Police - City Under Siege (U) [!].gen` at `0x3220E`
- `Genesis 6-Pak (U) [!].gen` at `0x84856`
- `Genesis 6-Pak (U) [!].gen` at `0xA17DE`
- `Genesis 6-Pak (U) [!].gen` at `0x103180`
- `Genesis 6-Pak (U) [!].gen` at `0x1882A2`
- `Genesis 6-Pak (U) [!].gen` at `0x2816FA`
- `Golden Axe (W) (REV01) [!].gen` at `0x32C2`
- `Kid Chameleon (UE) [!].gen` at `0x134EA`
- `Mega Games 10 (Brazil).bin` at `0x84856`
- `Mega Games 10 (Brazil).bin` at `0xA5A3E`
- `Mega Games 10 (Brazil).bin` at `0x103180`
- `Mega Games 10 (Brazil).bin` at `0x1882A2`
- `Mega Games 10 (Brazil).bin` at `0x2816FA`
- `Mega Games 10 (Brazil).bin` at `0x38099C`
- `Mega Games 2 (E) [!].gen` at `0xAC4`
- `Mega Games 2 (E) [!].gen` at `0x882E6`
- `Mega Games 2 (E) [!].gen` at `0x103280`
- `Mega Games 3 (E) [!].gen` at `0x80AF4`
- ... and 47 more match(es).
