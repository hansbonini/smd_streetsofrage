; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0733C2: 0733C2-0733CA (confirmed: executed in the CDL runs)

sub_0733C2:
		move.b  (a4)+,d5
		move.b  d5,$000D(a3)
		rts
