; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00B20E: 00B20E-00B21E (confirmed: executed in the CDL runs)

sub_00B20E:
		move.l  $001C(a0),d0
		add.l   d0,$0010(a0)
		move.l  $0020(a0),d0
		add.l   d0,$0014(a0)
