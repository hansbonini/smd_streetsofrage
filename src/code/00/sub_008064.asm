; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_008064: 008064-00808C (confirmed: executed in the CDL runs)

sub_008064:
		move.l  #$00800000,d4
		lea     ($00C00004).l,a2
		lea     -$0004(a2),a3
		move.l  (a1)+,d0
		move.w  (a1)+,d1
		move.w  (a1)+,d2
loc_00807A:
		move.l  d0,(a2)
		move.w  d1,d3
loc_00807E:
		move.w  (a1)+,(a3)
		dbf     d3,loc_00807E
		add.l   d4,d0
		dbf     d2,loc_00807A
		rts
