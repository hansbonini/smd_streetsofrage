; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006F5E: 006F5E-006F6A (confirmed: executed in the CDL runs)

sub_006F5E:
		addq.b  #$01,$0030(a0)
		move.w  #$0040,$0062(a0)
		rts
