; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012CCA: 012CCA-012CE0 (traced: reached by the static sweep)

sub_012CCA:
		btst.b  #$01,($FA72).w
		beq.s   loc_012CDE
		move.b  #$06,$005A(a0)
		move.b  #$12,$0030(a0)
loc_012CDE:
		rts
