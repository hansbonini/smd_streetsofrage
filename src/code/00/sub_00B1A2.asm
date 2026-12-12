; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00B1A2: 00B1A2-00B1D6 (confirmed: executed in the CDL runs)

sub_00B1A2:
		move.w  d0,$0008(a0)
		moveq.l #$00,d1
		move.b  d1,$000A(a0)
		adda.w  $00(a1,d0.w),a1
		addq.w  #$0001,a1
		move.b  (a1),$000C(a0)
		move.b  (a1),$000D(a0)
		subq.w  #$0001,a1
		move.w  $0002(a1),d0
		bclr.l  #$0F,d0
		lea     $01(a1,d0.w),a1
		beq.s   loc_00B1CC
		addq.w  #$0002,a1
loc_00B1CC:
		move.b  (a1)+,$0002(a0)
		move.b  (a1)+,$0003(a0)
		rts
