; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013188: 013188-013204 (traced: reached by the static sweep)

sub_013188:
		jsr     (sub_00B20E).l
		cmpi.l  #$00030000,$0014(a0)
		bgt.s   loc_0131A2
		move.l  #$00030000,$0014(a0)
		bra.s   loc_0131B4
loc_0131A2:
		cmpi.l  #$00708000,$0014(a0)
		blt.s   loc_0131BC
		move.l  #$00708000,$0014(a0)
loc_0131B4:
		move.l  #$00000000,$0020(a0)
loc_0131BC:
		tst.w   $001C(a0)
		bpl.s   loc_0131CC
		cmpi.w  #$00B8,$0028(a0)
		bcs.s   loc_0131F4
		bra.s   loc_0131D4
loc_0131CC:
		cmpi.w  #$0188,$0028(a0)
		bcc.s   loc_0131F4
loc_0131D4:
		move.l  #$00100050,d0
		jsr     sub_012A78(pc)
		tst.w   d7
		beq.s   loc_0131E6
		jmp     sub_013ED8(pc)
loc_0131E6:
		move.b  #$00,$005B(a0)
		move.b  #$02,$0030(a0)
		rts
loc_0131F4:
		jsr     sub_014048(pc)
		move.l  #$00080000,$0020(a0)
		jsr     sub_01401E(pc)
