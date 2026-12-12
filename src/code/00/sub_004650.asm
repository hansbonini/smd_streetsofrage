; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_004650: 004650-004710 (confirmed: executed in the CDL runs)

sub_004650:
		cmpi.b  #$02,$007C(a0)
		beq.s   loc_00465A
		rts
loc_00465A:
		jsr     sub_007EBE(pc)
		bne.w   loc_00470E
		lea     FrameAttrTable(pc),a1
		move.w  $0008(a0),d1
		lsr.w   #$01,d1
		andi.b  #$FE,d1
		cmpi.b  #$12,d1
		beq.s   loc_004696
		movea.w $007E(a0),a2
		move.w  $0010(a0),d0
		move.w  $0010(a2),d2
		btst.b  #$01,$0009(a0)
		beq.s   loc_004690
		move.w  d1,d3
		move.w  d0,d2
		move.w  d3,d0
loc_004690:
		cmp.w   d0,d2
		bcs.w   loc_00470E
loc_004696:
		adda.w  $00(a1,d1.w),a1
		moveq.l #$00,d0
		move.b  $0050(a0),d0
		move.b  $00(a1,d0.w),d0
		add.b   $000A(a0),d0
		move.b  $03(a1,d0.w),d0
		lsr.b   #$04,d0
		move.b  d0,$0050(a6)
		move.b  #$49,$0000(a6)
		move.w  $0010(a0),$0010(a6)
		move.w  $0014(a0),$0014(a6)
		move.w  $0018(a0),$0018(a6)
		move.b  $0001(a0),d0
		andi.b  #$10,d0
		or.b    d0,$0001(a6)
		lea     data_004710(pc),a1
		move.w  $00(a1,d1.w),d0
		bclr.l  #$0F,d0
		beq.s   loc_00470E
		lea     $00(a1,d0.w),a1
		moveq.l #$00,d0
		move.b  $0050(a0),d0
		add.w   d0,d0
		move.b  $00(a1,d0.w),d1
		ext.w   d1
		btst.b  #$01,$0009(a0)
		beq.s   loc_004700
		neg.w   d1
loc_004700:
		add.w   d1,$0010(a6)
		move.b  $01(a1,d0.w),d1
		ext.w   d1
		add.w   d1,$0018(a6)
loc_00470E:
		rts
