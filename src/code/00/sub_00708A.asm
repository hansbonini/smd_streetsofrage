; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00708A: 00708A-0070BA (confirmed: executed in the CDL runs)

sub_00708A:
		subq.b  #$01,($FA5F).w
		bpl.s   loc_0070B8
		move.b  #$03,($FA5F).w
		addq.b  #$01,($FA5E).w
		cmpi.b  #$05,($FA5E).w
		bcs.s   loc_0070A6
		clr.b   ($FA5E).w
loc_0070A6:
		moveq.l #$00,d0
		move.b  ($FA5E).w,d0
		add.w   d0,d0
		lea     data_0070BA(pc,d0.w),a6
		jmp     (sub_01053E).l
loc_0070B8:
		rts
