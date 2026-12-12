; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_07353E: 07353E-07354A (confirmed: executed in the CDL runs)

sub_07353E:
		move.b  (a4)+,d0
		move.b  (a4)+,d1
		move.b  d0,$0028(a3)
		move.b  d1,$0029(a3)
