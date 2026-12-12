; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_073854: 073854-07385E (confirmed: executed in the CDL runs)

sub_073854:
		move.b  (a4)+,d0
		neg.b   d0
		add.b   d0,$0009(a3)
		rts
