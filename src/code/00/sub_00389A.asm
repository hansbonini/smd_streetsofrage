; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00389A: 00389A-0038A6 (confirmed: executed in the CDL runs)

sub_00389A:
		move.l  #$0000E800,d0
loc_0038A0:
		add.l   d0,$0024(a0)
		rts
