; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01177A: 01177A-0117BC (traced: reached by the static sweep)

sub_01177A:
		lea     ($B880).w,a0
loc_01177E:
		moveq.l #$08,d1
		lea     ($FF09).w,a4
		cmpa.w  #$B800,a0
		beq.s   loc_011790
		moveq.l #$3C,d1
		lea     ($FF11).w,a4
loc_011790:
		lea     ($00FF600A).l,a5
		lea     $00(a5,d1.w),a5
		move.w  #$07DB,d1
		moveq.l #$02,d7
loc_0117A0:
		moveq.l #$00,d0
		move.b  (a4),d0
		lsr.b   #$04,d0
		add.w   d1,d0
		move.w  d0,(a5)+
		moveq.l #$00,d0
		move.b  (a4)+,d0
		andi.b  #$0F,d0
		add.w   d1,d0
		move.w  d0,(a5)+
		dbf     d7,loc_0117A0
		rts
