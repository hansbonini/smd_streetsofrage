; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01199E: 01199E-0119AC (confirmed: executed in the CDL runs)

sub_01199E:
		move.w  #$0003,($FF1A).w
		move.w  #$0003,($FF1C).w
		rts
