; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0125E6: 0125E6-0125F6 (confirmed: executed in the CDL runs)

sub_0125E6:
		move.l  (a1),d0
		beq.s   loc_0125F4
		jsr     (sub_008064).l
		clr.l   -$000E(a1)
loc_0125F4:
		rts
