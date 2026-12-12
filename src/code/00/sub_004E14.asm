; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_004E14: 004E14-004E6C (confirmed: executed in the CDL runs)

sub_004E14:
		move.w  #$06C0,d2
		moveq.l #$00,d0
		moveq.l #$0A,d1
		lea     ($FF20).w,a4
		cmpa.w  #$B800,a0
		beq.s   loc_004E2E
		moveq.l #$34,d0
		moveq.l #$E6,d1
		lea     ($FF23).w,a4
loc_004E2E:
		lea     ($00FF6020).l,a5
		lea     $00(a5,d0.w),a5
		moveq.l #$00,d0
		move.b  (a4)+,d0
		cmpi.b  #$10,d0
		bcs.s   loc_004E44
		moveq.l #$09,d0
loc_004E44:
		add.w   d0,d0
		add.w   d2,d0
		move.w  d0,(a5)
		addq.w  #$0001,d0
		move.w  d0,$0050(a5)
		moveq.l #$00,d0
		move.b  (a4)+,d0
		cmpi.b  #$10,d0
		bcs.s   loc_004E5C
		moveq.l #$09,d0
loc_004E5C:
		add.w   d0,d0
		add.w   d2,d0
		move.w  d0,$00(a5,d1.w)
		addq.w  #$0001,d0
		move.w  d0,$50(a5,d1.w)
		rts
