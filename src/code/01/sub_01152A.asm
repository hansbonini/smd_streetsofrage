; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01152A: 01152A-011564 (confirmed: executed in the CDL runs)

sub_01152A:
		move.w  ($ED80).w,d7
		beq.s   loc_011528
		subq.w  #$0001,d7
		clr.w   ($ED80).w
		move.l  #$00800000,d4
		lea     ($ED84).w,a4
loc_011540:
		movea.l (a4)+,a1
		move.w  (a4)+,d1
		move.w  (a4)+,d2
		move.w  (a4)+,d0
		swap    d0
		move.w  #$0003,d0
loc_01154E:
		move.l  d0,(a3)
		move.w  d1,d3
loc_011552:
		move.w  (a1)+,(a2)
		dbf     d3,loc_011552
		add.l   d4,d0
		dbf     d2,loc_01154E
		dbf     d7,loc_011540
		rts
