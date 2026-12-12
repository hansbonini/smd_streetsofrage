; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00479C: 00479C-004884 (confirmed: executed in the CDL runs)

sub_00479C:
		movea.w $004C(a0),a1
		cmpi.b  #$01,$0000(a1)
		bne.w   sub_004A5A
		move.b  $0030(a0),d1
		andi.b  #$FE,d1
		cmpi.b  #$84,d1
		bne.s   loc_0047BC
		moveq.l #$30,d0
		bra.s   loc_004804
loc_0047BC:
		move.w  $0008(a0),d0
		cmpi.w  #$0070,d0
		bcs.w   loc_004882
		cmp.b   $0048(a0),d0
		bne.s   loc_0047DA
		move.b  $000A(a0),d1
		cmp.b   $0047(a0),d1
		beq.w   loc_004882
loc_0047DA:
		andi.w  #$00FC,d0
		cmpi.b  #$9C,d0
		bne.s   loc_0047F0
		btst.b  #$06,$0059(a0)
		beq.s   loc_0047F0
		move.w  #$00A8,d0
loc_0047F0:
		cmpi.w  #$007C,d0
		bne.s   loc_004800
		tst.b   $004A(a0)
		bne.s   loc_004800
		move.w  #$00A4,d0
loc_004800:
		subi.w  #$0070,d0
loc_004804:
		lea     data_004884(pc),a2
		lsr.w   #$01,d0
		move.w  $00(a2,d0.w),d0
		bclr.l  #$0F,d0
		beq.s   loc_004882
		move.b  d0,d2
		andi.b  #$01,d2
		andi.w  #$FFFE,d0
		lea     $00(a2,d0.w),a2
		moveq.l #$00,d0
		move.b  $0050(a0),d0
		move.b  $00(a2,d0.w),d0
		add.b   $0050(a1),d0
		move.b  $00(a2,d0.w),d0
		lea     $00(a2,d0.w),a2
		moveq.l #$00,d1
		move.b  $000A(a0),d1
		add.w   d1,d1
		move.b  $00(a2,d1.w),d0
		ext.w   d0
		btst.b  #$00,$0030(a0)
		beq.s   loc_004850
		neg.w   d0
loc_004850:
		add.w   $0010(a1),d0
		tst.b   d2
		beq.s   loc_004862
		sub.w   $0010(a0),d0
		sub.w   d0,$0010(a1)
		bra.s   loc_004866
loc_004862:
		move.w  d0,$0010(a0)
loc_004866:
		move.b  $01(a2,d1.w),d0
		ext.w   d0
		add.w   $0018(a1),d0
		move.w  d0,$0018(a0)
		cmpi.w  #$0078,$0008(a0)
		bcc.s   loc_004882
		move.w  $0014(a1),$0014(a0)
loc_004882:
		rts
