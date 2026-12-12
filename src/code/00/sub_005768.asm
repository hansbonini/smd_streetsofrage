; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_005768: 005768-0057C2 (traced: reached by the static sweep)

sub_005768:
		lea     ($00FF600A).l,a2
		cmpa.w  #$B800,a0
		bne.s   loc_00577A
		lea     data_0057C2(pc),a3
		bra.s   loc_005782
loc_00577A:
		lea     $0034(a2),a2
		lea     data_0057CA(pc),a3
loc_005782:
		move.w  (a3)+,d7
		move.w  (a3)+,d1
loc_005786:
		moveq.l #$00,d0
		move.b  (a3)+,d0
		add.w   d1,d0
		move.w  d0,(a2)+
		dbf     d7,loc_005786
		lea     ($FF09).w,a4
		cmpa.w  #$B800,a0
		beq.s   loc_0057A0
		lea     ($FF11).w,a4
loc_0057A0:
		move.w  #$07DB,d1
		moveq.l #$02,d7
loc_0057A6:
		moveq.l #$00,d0
		move.b  (a4),d0
		lsr.b   #$04,d0
		add.w   d1,d0
		move.w  d0,(a2)+
		moveq.l #$00,d0
		move.b  (a4)+,d0
		andi.b  #$0F,d0
		add.w   d1,d0
		move.w  d0,(a2)+
		dbf     d7,loc_0057A6
		rts
