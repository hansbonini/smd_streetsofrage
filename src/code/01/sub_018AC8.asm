; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018AC8: 018AC8-018AF2 (confirmed: executed in the CDL runs)

sub_018AC8:
		lea     ($FF11).w,a2
		move.l  #$50BE0003,d0
loc_018AD2:
		move.l  d0,($00C00004).l
		moveq.l #$02,d7
loc_018ADA:
		moveq.l #$00,d0
		move.b  (a2)+,d0
		move.w  d0,d1
		lsr.w   #$04,d0
		add.w   d6,d0
		move.w  d0,(a1)
		andi.b  #$0F,d1
		add.w   d6,d1
		move.w  d1,(a1)
		dbf     d7,loc_018ADA
