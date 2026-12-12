; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_004192: 004192-0041EA (confirmed: executed in the CDL runs)

sub_004192:
		move.w  d1,d0
		lsl.w   #$02,d1
		add.w   d0,d1
		move.w  $0010(a0),d0
		move.b  $00(a5,d1.w),d2
		ext.w   d2
		add.w   d2,d0
		move.w  d0,(a1)+
		move.b  $01(a5,d1.w),d2
		ext.w   d2
		add.w   d2,d0
		move.w  d0,(a1)+
		move.w  $0014(a0),d0
		moveq.l #$00,d2
		move.b  $02(a5,d1.w),d2
		add.w   d2,d2
		move.b  $00(a6,d2.w),d3
		ext.w   d3
		add.w   d3,d0
		move.w  d0,(a1)+
		move.b  $01(a6,d2.w),d3
		ext.w   d3
		add.w   d3,d0
		move.w  d0,(a1)+
		move.w  $0018(a0),d0
		move.b  $03(a5,d1.w),d2
		ext.w   d2
		add.w   d2,d0
		move.w  d0,(a1)+
		move.b  $04(a5,d1.w),d2
		ext.w   d2
		add.w   d2,d0
		move.w  d0,(a1)+
		rts
