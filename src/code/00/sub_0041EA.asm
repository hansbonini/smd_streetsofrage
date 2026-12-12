; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0041EA: 0041EA-00423C (confirmed: executed in the CDL runs)

sub_0041EA:
		lea     FrameAttrTable(pc),a1
		move.w  $0008(a0),d0
		lsr.w   #$01,d0
		andi.b  #$FE,d0
		adda.w  $00(a1,d0.w),a1
		move.b  $0050(a0),d0
		move.b  $00(a1,d0.w),d0
		add.b   $000A(a0),d0
		move.b  $03(a1,d0.w),d0
		tst.b   ($FA43).w
		beq.s   loc_004224
		move.b  d0,d1
		andi.b  #$F0,d1
		andi.b  #$0F,d0
		move.b  d0,d2
		add.b   d0,d0
		add.b   d2,d0
		add.b   d1,d0
loc_004224:
		move.b  d0,$0034(a0)
		andi.b  #$0F,$0034(a0)
		lsr.b   #$04,d0
		andi.b  #$FE,$0042(a0)
		or.b    d0,$0042(a0)
		rts
