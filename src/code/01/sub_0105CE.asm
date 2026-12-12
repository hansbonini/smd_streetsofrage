; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0105CE: 0105CE-01061C (confirmed: executed in the CDL runs)

sub_0105CE:
		move.w  ($FB0C).w,d7
		andi.b  #$03,d7
		muls.w  #$0006,d7
		move.w  data_0105B8(pc,d7.w),d0
		bmi.w   loc_010616
		lea     ($F400).w,a1
		lea     ($F480).w,a2
loc_0105EA:
		move.w  (a2),d4
		move.w  (a1),d3
		move.w  d3,d5
		and.w   data_0105BA(pc,d7.w),d3
		and.w   data_0105BA(pc,d7.w),d4
		add.w   data_0105B8(pc,d7.w),d3
		cmp.w   d3,d4
		bcs.s   loc_010608
		and.w   data_0105BC(pc,d7.w),d5
		or.w    d5,d3
		move.w  d3,(a1)
loc_010608:
		addq.w  #$0002,a1
		addq.w  #$0002,a2
		dbf     d6,loc_0105EA
		move.b  #$01,($FA01).w
loc_010616:
		subq.w  #$0001,($FB0C).w
		rts
