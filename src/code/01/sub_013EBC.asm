; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013EBC: 013EBC-013ED0 (traced: reached by the static sweep)

sub_013EBC:
		move.w  ($FFC6).w,d0
		add.w   d0,d0
		move.b  data_013ED0(pc,d0.w),$0033(a0)
		move.b  data_013ED1(pc,d0.w),$0034(a0)
		rts
