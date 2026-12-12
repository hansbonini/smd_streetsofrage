; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0012E4: 0012E4-0012FE (confirmed: executed in the CDL runs)

sub_0012E4:
		move.w  ($FFC6).w,d0
		muls.w  #$0007,d0
		lea     data_0012FE(pc,d0.w),a6
		move.l  #$44A40003,d7
		moveq.l #$06,d6
		moveq.l #$00,d5
		jmp     loc_0011F2(pc)
