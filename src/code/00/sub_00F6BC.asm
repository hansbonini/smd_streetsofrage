; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00F6BC: 00F6BC-00F728 (traced: reached by the static sweep)

sub_00F6BC:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00F6F4
		movea.w $0042(a0),a1
		move.l  #$0002C000,d1
		move.w  $0010(a1),d0
		cmp.w   $0010(a0),d0
		blt.s   loc_00F6DA
		neg.l   d1
loc_00F6DA:
		move.l  d1,$001C(a0)
		move.l  #$00022000,d1
		move.w  $0014(a1),d0
		cmp.w   $0014(a0),d0
		bgt.s   loc_00F6F0
		neg.l   d1
loc_00F6F0:
		move.l  d1,$0020(a0)
loc_00F6F4:
		jsr     sub_00F7C0(pc)
		bmi.s   loc_00F71E
		movea.w $0042(a0),a1
		move.w  $0014(a1),d0
		sub.w   $0014(a0),d0
		bpl.s   loc_00F70A
		neg.w   d0
loc_00F70A:
		cmpi.w  #$0008,d0
		bgt.w   sub_009E68
		jsr     sub_0097CE(pc)
		beq.s   loc_00F720
		move.w  #$0B00,$0030(a0)
loc_00F71E:
		rts
loc_00F720:
		move.w  #$0700,$0030(a0)
		rts
