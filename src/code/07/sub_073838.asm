; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_073838: 073838-07384A (confirmed: executed in the CDL runs)

sub_073838:
		move.b  (a4)+,d0
		neg.b   d0
		andi.b  #$0F,d0
		add.b   $0003(a3),d0
		move.b  d0,$0009(a3)
		rts
