; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00CA8E: 00CA8E-00CAA2 (confirmed: executed in the CDL runs)

sub_00CA8E:
		ori.b   #$01,$0001(a0)
		move.w  #$0028,$0054(a0)
		move.b  #$01,$0030(a0)
		rts
