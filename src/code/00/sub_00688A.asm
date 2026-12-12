; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00688A: 00688A-006894 (confirmed: executed in the CDL runs)

sub_00688A:
		subq.b  #$01,$000D(a0)
		beq.w   sub_00B17E
		rts
