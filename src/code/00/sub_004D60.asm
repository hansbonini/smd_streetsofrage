; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_004D60: 004D60-004DEC (confirmed: executed in the CDL runs)

sub_004D60:
		moveq.l #$08,d1
		lea     ($FF09).w,a4
		lea     ($FF26).w,a1
		cmpa.w  #$B800,a0
		beq.s   loc_004D7A
		moveq.l #$3C,d1
		lea     ($FF11).w,a4
		lea     ($FF27).w,a1
loc_004D7A:
		moveq.l #$00,d0
		move.b  (a1),d0
		add.w   d0,d0
		add.w   d0,d0
		move.l  data_004DEC(pc,d0.w),d0
		andi.l  #$FFFFFFF0,-$0001(a4)
		move.l  -$0001(a4),d2
		cmp.l   d0,d2
		bcs.s   loc_004DC0
		addq.b  #$01,(a1)
		moveq.l #$BE,d7
		jsr     sub_0035D6(pc)
		movem.l d1/a4,-(a7)
		lea     ($FF21).w,a6
		cmpa.w  #$B800,a0
		beq.s   loc_004DB0
		lea     ($FF24).w,a6
loc_004DB0:
		moveq.l #$00,d7
		jsr     (sub_010DCA).l
		jsr     sub_004E14(pc)
		movem.l (a7)+,d1/a4
loc_004DC0:
		lea     ($00FF600A).l,a5
		lea     $00(a5,d1.w),a5
		move.w  #$07DB,d1
		moveq.l #$02,d7
loc_004DD0:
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
		dbf     d7,loc_004DD0
		rts
