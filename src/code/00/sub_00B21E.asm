; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00B21E: 00B21E-00B228 (confirmed: executed in the CDL runs)

sub_00B21E:
		move.l  $0024(a0),d0
		add.l   d0,$0018(a0)
		rts
