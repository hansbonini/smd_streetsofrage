; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_073614: 073614-07361E (confirmed: executed in the CDL runs)

sub_073614:
		ori.b   #$80,d0
		move.b  d0,$0010(a3)
		rts
