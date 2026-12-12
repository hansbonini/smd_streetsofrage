; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01119E: 01119E-011210 (confirmed: executed in the CDL runs)

sub_01119E:
		lea     ($EE00).w,a5
		lea     (PaletteCycleTable).l,a3
		lea     ($EE40).w,a4
		move.w  ($FF02).w,d0
		add.w   d0,d0
		move.w  $00(a3,d0.w),d0
		adda.l  d0,a3
		moveq.l #$00,d4
loc_0111BA:
		tst.w   $00(a3,d4.w)
		bmi.s   loc_01120C
		movea.l a3,a6
		move.w  $00(a6,d4.w),d0
		adda.l  d0,a6
		move.w  #$0001,(a5)+
		move.w  (a6)+,d0
		move.w  d0,(a5)+
		move.w  d0,(a5)+
		move.w  #$0000,(a5)+
		move.w  (a6)+,(a5)+
		move.w  a4,(a5)+
		move.w  (a6)+,(a5)+
loc_0111DC:
		move.w  (a6),d0
		andi.w  #$0010,d0
		move.w  (a6),d1
		rol.w   #$04,d1
		andi.w  #$000F,d1
		or.w    d1,d0
		move.w  (a6),d1
		andi.w  #$0100,d1
		lsr.w   #$03,d1
		or.w    d1,d0
		add.w   d0,d0
		move.w  (a6)+,d2
		move.w  d2,d1
		andi.w  #$0EEE,d1
		move.w  d0,(a4)+
		move.w  d1,(a4)+
		lsr.w   #$01,d2
		bcc.s   loc_0111DC
		addq.w  #$0002,d4
		bra.s   loc_0111BA
loc_01120C:
		clr.w   (a5)
		rts
