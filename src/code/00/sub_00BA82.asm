; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BA82: 00BA82-00BAA8 (confirmed: executed in the CDL runs)

sub_00BA82:
		moveq.l #$00,d1
		move.b  (a1)+,d1
		tst.w   d7
		beq.s   loc_00BA96
		tst.b   d1
		bmi.s   loc_00BA96
		move.w  $005A(a0),d1
		bra.w   loc_00BAB4
loc_00BA96:
		move.b  d1,d7
		ext.w   d7
		bgt.s   sub_00BAB2
		neg.w   d7
		add.w   d7,d7
		move.w  jtbl_00BAA8(pc,d7.w),d7
		jmp     jtbl_00BAA8(pc,d7.w)
