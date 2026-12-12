; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014E5E: 014E5E-014E8E (traced: reached by the static sweep)

sub_014E5E:
		moveq.l #$00,d0
		moveq.l #$00,d1
		move.b  $005A(a0),d0
		move.b  data_014E8E(pc,d0.w),d1
		move.w  d1,$0054(a0)
		movea.w $005C(a0),a1
		add.w   d0,d0
		move.w  data_014E92(pc,d0.w),d1
		move.w  data_014E9A(pc,d0.w),d2
		tst.w   $0058(a0)
		bmi.s   loc_014E84
		neg.w   d1
loc_014E84:
		add.w   d1,$0010(a1)
		add.w   d2,$0018(a1)
		rts
