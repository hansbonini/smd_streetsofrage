; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_010576: 010576-0105B8 (confirmed: executed in the CDL runs)

sub_010576:
		moveq.l #$3F,d7
		lea     ($F400).w,a1
		move.b  #$01,($FA01).w
		move.w  ($FB0C).w,d2
		andi.b  #$03,d2
		muls.w  #$0006,d2
		move.w  data_0105B8(pc,d2.w),d0
		bmi.s   loc_0105B2
		move.w  data_0105BA(pc,d2.w),d1
		move.w  data_0105BC(pc,d2.w),d2
loc_01059C:
		move.w  (a1),d3
		move.w  d3,d4
		and.w   d1,d3
		sub.w   d0,d3
		bmi.s   loc_0105AC
		and.w   d2,d4
		or.w    d4,d3
		move.w  d3,(a1)
loc_0105AC:
		addq.w  #$0002,a1
		dbf     d7,loc_01059C
loc_0105B2:
		subq.w  #$0001,($FB0C).w
		rts
