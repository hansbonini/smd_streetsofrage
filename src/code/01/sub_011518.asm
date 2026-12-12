; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011518: 011518-01152A (confirmed: executed in the CDL runs)

sub_011518:
		movea.w d1,a1
		moveq.l #$05,d2
loc_01151C:
		move.l  d0,(a3)
		jsr     sub_0104B6(pc)
		add.l   d4,d0
		dbf     d2,loc_01151C
loc_011528:
		rts
