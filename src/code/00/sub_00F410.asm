; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00F410: 00F410-00F482 (traced: reached by the static sweep)

sub_00F410:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00F434
		moveq.l #$14,d0
		jsr     sub_0096C0(pc)
		move.w  #$0303,$000C(a0)
		bset.b  #$02,$0001(a0)
		move.b  #$04,$0050(a0)
		clr.b   $0052(a0)
loc_00F434:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00F470
		bsr.s   sub_00F482
		bmi.s   loc_00F470
		cmpi.b  #$02,$000A(a0)
		beq.s   loc_00F472
		tst.b   $000A(a0)
		bne.s   loc_00F470
		bset.b  #$01,$0031(a0)
		bne.s   loc_00F470
		subq.b  #$01,$0050(a0)
		beq.s   loc_00F47A
		jsr     (sub_000E46).l
		move.b  #$28,$0000(a1)
		move.w  a0,$0042(a1)
		move.b  #$01,$0040(a1)
loc_00F470:
		rts
loc_00F472:
		bclr.b  #$01,$0031(a0)
		rts
loc_00F47A:
		move.w  #$0100,$0030(a0)
		rts
