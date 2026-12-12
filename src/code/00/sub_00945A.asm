; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00945A: 00945A-009484 (confirmed: executed in the CDL runs)

sub_00945A:
		moveq.l #$00,d0
		move.b  $0041(a0),d0
		move.w  d0,d1
		andi.b  #$0F,d0
		lsr.b   #$04,d1
		lea     data_009484(pc),a1
		move.b  $00(a1,d0.w),d0
		ext.w   d0
		move.w  d0,$0068(a0)
		move.b  $00(a1,d1.w),d1
		andi.w  #$00FF,d1
		move.w  d1,$0066(a0)
		rts
