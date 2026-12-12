; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_005DE0: 005DE0-005DEA (confirmed: executed in the CDL runs)

sub_005DE0:
		subq.b  #$01,$0056(a0)
		beq.w   sub_00B17E
		rts
