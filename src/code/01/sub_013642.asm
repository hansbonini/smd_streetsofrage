; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013642: 013642-013658 (traced: reached by the static sweep)

sub_013642:
		clr.b   $007C(a1)
		clr.w   $007E(a1)
		move.b  #$00,$005B(a0)
		move.b  #$05,$0030(a0)
		rts
