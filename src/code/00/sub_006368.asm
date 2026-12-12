; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006368: 006368-006372 (traced: reached by the static sweep)

sub_006368:
		subq.b  #$01,$0056(a0)
		beq.w   sub_00B17E
		rts
