; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0183F0: 0183F0-018468 (traced: reached by the static sweep)

sub_0183F0:
		lea     data_018468(pc),a6
		lea     (data_06EE52-$4).l,a5
		lea     ($00FF8000).l,a4
		move.l  #$438E0003,(a4)+
		move.l  #$00190001,(a4)+
		moveq.l #$0C,d7
loc_01840E:
		moveq.l #$00,d0
		move.b  (a6)+,d0
		cmpi.b  #$00,d0
		beq.s   loc_01845E
		lsl.w   #$02,d0
		move.w  #$2100,d1
		move.b  $00(a5,d0.w),d1
		move.w  d1,(a4)+
		move.b  $02(a5,d0.w),d1
		move.w  d1,(a4)+
		move.b  $01(a5,d0.w),d1
		move.w  d1,$0030(a4)
		move.b  $03(a5,d0.w),d1
		move.w  d1,$0032(a4)
loc_01843A:
		dbf     d7,loc_01840E
		move.w  ($FF02).w,d0
		add.w   d0,d0
		addi.w  #$26C2,d0
		move.w  d0,-$001A(a4)
		addq.w  #$0001,d0
		move.w  d0,$001A(a4)
		move.b  #$01,($FA4F).w
		addq.w  #$0002,($FB4C).w
		rts
loc_01845E:
		moveq.l #$00,d0
		move.l  d0,(a4)+
		move.l  d0,$0030(a4)
		bra.s   loc_01843A
