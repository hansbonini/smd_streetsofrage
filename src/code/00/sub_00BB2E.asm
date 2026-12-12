; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BB2E: 00BB2E-00BB40 (confirmed: executed in the CDL runs)

sub_00BB2E:
		ori.b   #$01,$0001(a0)
		move.w  #$0090,$0054(a0)
		move.b  #$01,$0030(a0)
