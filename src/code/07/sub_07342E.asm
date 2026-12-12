; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_07342E: 07342E-07343A (confirmed: executed in the CDL runs)

sub_07342E:
		move.b  (a4)+,$0016(a3)
		move.b  $0016(a3),$001C(a3)
		rts
