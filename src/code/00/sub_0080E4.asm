; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0080E4: 0080E4-00810C (confirmed: executed in the CDL runs)

sub_0080E4:
		lea     ($00C00004).l,a2
		lea     -$0004(a2),a3
		move.l  #$00800000,d7
loc_0080F4:
		move.l  d0,(a2)
		move.w  d1,d4
loc_0080F8:
		moveq.l #$00,d5
		move.b  (a1)+,d5
		add.w   d3,d5
		move.w  d5,(a3)
		dbf     d4,loc_0080F8
		add.l   d7,d0
		dbf     d2,loc_0080F4
		rts
