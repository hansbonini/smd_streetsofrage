; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002EE8: 002EE8-002EF2 (confirmed: executed in the CDL runs)

sub_002EE8:
		move.b  $0030(a0),d1
		andi.b  #$01,d1
		add.b   d1,d0
