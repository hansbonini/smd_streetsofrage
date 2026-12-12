; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BA02: 00BA02-00BA38 (confirmed: executed in the CDL runs)

sub_00BA02:
		andi.l  #$0000FFFF,d0
		move.l  #$00800000,d4
		lsl.l   #$02,d0
		lsr.w   #$02,d0
		ori.w   #$4000,d0
		swap    d0
		lea     ($00C00004).l,a2
		lea     -$0004(a2),a3
loc_00BA22:
		move.l  d0,(a2)
		move.w  d1,d3
loc_00BA26:
		moveq.l #$00,d7
		move.b  (a1)+,d7
		move.w  d7,(a3)
		dbf     d3,loc_00BA26
		add.l   d4,d0
		dbf     d2,loc_00BA22
		rts
