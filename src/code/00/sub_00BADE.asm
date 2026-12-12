; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BADE: 00BADE-00BAE6 (confirmed: executed in the CDL runs)

sub_00BADE:
		move.b  #$01,$0058(a0)
		rts
