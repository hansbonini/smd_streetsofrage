; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_07343A: 07343A-073446 (confirmed: executed in the CDL runs)

sub_07343A:
		move.b  (a4)+,$0017(a3)
		move.b  $0017(a3),$001D(a3)
		rts
