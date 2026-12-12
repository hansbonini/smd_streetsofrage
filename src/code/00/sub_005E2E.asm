; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_005E2E: 005E2E-005FC8 (confirmed: executed in the CDL runs)

sub_005E2E:
		move.b  $0051(a0),d0
		beq.s   loc_005E54
		cmpi.b  #$02,d0
		bne.s   loc_005E68
		bclr.b  #$00,$0001(a0)
		clr.b   $0051(a0)
		move.b  #$02,$0030(a0)
		move.w  #$0002,$0024(a0)
		jmp     sub_0095E8(pc)
loc_005E54:
		move.b  #$01,$0030(a0)
		movea.w $0052(a0),a1
		move.w  $0018(a1),$0018(a0)
		jmp     sub_0095E8(pc)
loc_005E68:
		movea.w $0052(a0),a1
		cmpi.b  #$01,$0000(a1)
		beq.w   loc_005EF8
		move.w  $0010(a1),$0010(a0)
		move.w  $0018(a1),$0018(a0)
		move.w  $0014(a1),$0014(a0)
		moveq.l #$00,d1
		move.w  $0008(a1),d0
		move.b  $000A(a1),d1
		move.w  d0,d2
		bclr.l  #$01,d0
		subi.w  #$001C,d0
		bmi.s   loc_005EE8
		bclr.b  #$00,$0001(a0)
		lsr.w   #$01,d0
		lea     data_0060A0(pc),a2
		adda.w  $00(a2,d0.w),a2
		move.w  d1,d3
		add.w   d1,d1
		add.w   d3,d1
		adda.w  d1,a2
		move.b  (a2)+,d3
		ext.w   d3
		move.b  (a2)+,d4
		ext.w   d4
		move.b  (a2),d5
		btst.l  #$01,d2
		beq.s   loc_005ECC
		neg.w   d3
		bchg.l  #$01,d5
loc_005ECC:
		add.w   d3,$0010(a0)
		add.w   d4,$0018(a0)
		moveq.l #$FF,d6
		bclr.l  #$00,d5
		beq.s   loc_005EDE
		moveq.l #$01,d6
loc_005EDE:
		add.w   d6,$0014(a0)
		move.b  d5,$0009(a0)
		rts
loc_005EE8:
		bset.b  #$00,$0001(a0)
		rts
loc_005EF0:
		jsr     sub_0095E8(pc)
		jmp     sub_00B17E(pc)
loc_005EF8:
		movea.w $005E(a1),a2
		cmpa.w  a2,a0
		bne.s   loc_005EF0
		move.w  $0008(a1),d0
		subi.w  #$0028,d0
		bcs.s   loc_005F10
		cmpi.w  #$001C,d0
		bcs.s   loc_005F1A
loc_005F10:
		bset.b  #$00,$0001(a0)
		jmp     sub_0095E8(pc)
loc_005F1A:
		bclr.b  #$00,$0001(a0)
		lsr.w   #$01,d0
		andi.b  #$FE,d0
		lea     data_005FC8(pc),a2
		move.w  $00(a2,d0.w),d0
		lea     $00(a2,d0.w),a2
		moveq.l #$00,d0
		move.b  $0050(a1),d0
		move.b  $00(a2,d0.w),d0
		lea     $00(a2,d0.w),a2
		move.b  $000A(a1),d0
		move.w  d0,d1
		add.w   d0,d0
		add.w   d1,d0
		move.b  $00(a2,d0.w),d1
		move.b  $02(a2,d0.w),d2
		bclr.l  #$07,d2
		andi.b  #$FE,d2
		cmpi.b  #$0C,$0000(a0)
		bne.s   loc_005F64
		moveq.l #$00,d2
loc_005F64:
		ext.w   d1
		btst.b  #$01,$0009(a1)
		beq.s   loc_005F74
		neg.w   d1
		bchg.l  #$01,d2
loc_005F74:
		add.w   $0010(a1),d1
		move.w  d1,$0010(a0)
		move.b  d2,$0009(a0)
		move.b  $01(a2,d0.w),d1
		ext.w   d1
		add.w   $0018(a1),d1
		move.w  d1,$0018(a0)
		move.w  $0014(a1),$0014(a0)
		move.b  $02(a2,d0.w),d2
		bclr.l  #$07,d2
		beq.s   loc_005FA4
		ori.b   #$80,$0001(a1)
loc_005FA4:
		andi.b  #$01,d2
		beq.w   sub_0095E8
		jsr     sub_00AA22(pc)
		beq.s   loc_005FC4
		move.b  d7,$007C(a0)
		cmpi.b  #$01,$0000(a1)
		bne.s   loc_005FC4
		move.b  #$01,$007D(a1)
loc_005FC4:
		jmp     sub_0095CE(pc)
