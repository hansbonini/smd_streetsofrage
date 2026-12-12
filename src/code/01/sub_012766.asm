; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012766: 012766-0127BA (confirmed: executed in the CDL runs)

sub_012766:
		moveq.l #$07,d0
		cmpa.w  #$B800,a0
		beq.s   loc_012770
		moveq.l #$06,d0
loc_012770:
		lea     ($FF4A).w,a5
		moveq.l #$09,d7
loc_012776:
		bclr.b  d0,(a5)
		adda.w  #$000C,a5
		dbf     d7,loc_012776
		moveq.l #$00,d0
		rts
loc_012784:
		lea     ($FFB6).w,a5
		lea     ($FF08).w,a6
		moveq.l #$07,d0
		cmpa.w  #$B800,a0
		beq.s   loc_01279A
		lea     ($FF10).w,a6
		moveq.l #$06,d0
loc_01279A:
		bset.b  d0,(a6)
		move.l  (a6)+,(a5)+
		move.w  ($FF02).w,(a5)
		addq.w  #$0001,(a5)+
		move.l  (a6)+,(a5)+
		move.w  ($FFC6).w,(a5)+
		lea     ($FF4A).w,a5
		moveq.l #$08,d7
loc_0127B0:
		bclr.b  d0,(a5)
		adda.w  #$000C,a5
		dbf     d7,loc_0127B0
