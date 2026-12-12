; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00EC88: 00EC88-00ED44 (confirmed: executed in the CDL runs)

sub_00EC88:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00ECB2
		move.b  #$08,$0050(a0)
		moveq.l #$00,d0
		jsr     sub_0096C0(pc)
		movea.w $0042(a0),a1
		move.w  $001C(a1),$0054(a0)
		move.b  #$05,$0051(a0)
		move.b  #$30,$0052(a0)
loc_00ECB2:
		jsr     sub_00A9BA(pc)
		bmi.w   loc_00ED3A
		jsr     sub_009E4C(pc)
		tst.b   $0040(a0)
		beq.s   loc_00ECD6
		move.w  $0010(a1),d0
		sub.w   $0010(a0),d0
		bpl.s   loc_00ECD0
		neg.w   d0
loc_00ECD0:
		cmpi.w  #$0040,d0
		bcs.s   loc_00ED3C
loc_00ECD6:
		move.w  $001C(a1),d0
		cmp.w   $0054(a0),d0
		beq.s   loc_00ECE6
		subq.b  #$01,$0051(a0)
		beq.s   loc_00ED34
loc_00ECE6:
		move.w  d0,$0054(a0)
		jsr     sub_009654(pc)
		jsr     sub_009604(pc)
		bne.s   loc_00ED14
		bset.b  #$02,$0001(a0)
		jsr     sub_009FE6(pc)
		tst.b   $0050(a0)
		bne.s   loc_00ED0E
		bset.b  #$02,$0001(a0)
		jmp     sub_009F6A(pc)
loc_00ED0E:
		subq.b  #$01,$0050(a0)
		rts
loc_00ED14:
		subq.b  #$01,$0052(a0)
		beq.s   loc_00ED34
		bclr.b  #$02,$0001(a0)
		move.b  #$08,$0050(a0)
		move.b  #$01,$000A(a0)
		move.b  #$01,$000D(a0)
		rts
loc_00ED34:
		move.w  #$0900,$0030(a0)
loc_00ED3A:
		rts
loc_00ED3C:
		move.w  #$0C00,$0030(a0)
		rts
