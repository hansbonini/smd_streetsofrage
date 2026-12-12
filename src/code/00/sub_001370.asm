; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001370: 001370-001390 (confirmed: executed in the CDL runs)

sub_001370:
		move.w  ($FFC8).w,d0
		muls.w  #$0050,d0
		lea     (data_01C9FC).l,a6
		lea     $00(a6,d0.w),a6
		move.l  #$45A40003,d7
		moveq.l #$0F,d6
		moveq.l #$04,d5
		jmp     loc_0011F2(pc)
