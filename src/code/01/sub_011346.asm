; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011346: 011346-011398 (confirmed: executed in the CDL runs)

sub_011346:
		tst.b   ($FA5D).w
		bne.w   sub_0113C6
		tst.b   ($FA0C).w
		beq.s   loc_011396
		subq.b  #$01,($FA0B).w
		bne.s   loc_011396
		move.b  ($FA0A).w,($FA0B).w
		addq.w  #$0001,($FB1A).w
		cmpi.w  #$0005,($FB1A).w
		bcs.s   loc_011370
		clr.w   ($FB1A).w
loc_011370:
		move.w  ($FB1A).w,d0
		move.b  data_011398(pc,d0.w),d0
		muls.w  #$0180,d0
		lea     ($00FF8000).l,a1
		adda.w  d0,a1
		move.w  a1,($FB1C).w
		move.w  ($FB1A).w,d0
		lsl.w   #$03,d0
		lea     data_01139E(pc,d0.w),a6
		jmp     sub_01053E(pc)
loc_011396:
		rts
