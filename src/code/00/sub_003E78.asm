; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_003E78: 003E78-003FA2 (confirmed: executed in the CDL runs)

sub_003E78:
		bclr.b  #$00,$004B(a0)
		tst.w   d6
		bne.s   loc_003E8C
		addi.w  #$FFF0,$0010(a0)
		move.w  #$00A0,d6
loc_003E8C:
		move.w  d6,$0018(a0)
		clr.w   $001A(a0)
		tst.l   $0024(a0)
		beq.w   loc_003DDA
		move.b  $0030(a0),d0
		andi.b  #$FE,d0
		cmpi.b  #$56,d0
		beq.s   loc_003F02
		cmpi.b  #$5C,d0
		beq.s   loc_003F24
		cmpi.b  #$72,d0
		beq.s   loc_003F24
		cmpi.b  #$88,d0
		beq.s   loc_003F24
		cmpi.b  #$94,d0
		bne.s   loc_003EDC
		moveq.l #$F0,d0
		cmpi.b  #$02,$0050(a0)
		bne.s   loc_003ECE
		moveq.l #$10,d0
loc_003ECE:
		btst.b  #$00,$0030(a0)
		beq.s   loc_003ED8
		neg.w   d0
loc_003ED8:
		add.w   d0,$0010(a0)
loc_003EDC:
		andi.b  #$FB,$004B(a0)
		clr.b   $0056(a0)
		moveq.l #$a1,d7
		jsr     sub_0035D6(pc)
		clr.l   $0024(a0)
		tst.b   $0060(a0)
		bne.s   loc_003EFC
		moveq.l #$14,d0
		jmp     sub_002EE8(pc)
loc_003EFC:
		moveq.l #$40,d0
		jmp     sub_002DE6(pc)
loc_003F02:
		moveq.l #$a3,d7
		jsr     sub_0035D6(pc)
		addq.b  #$01,$0040(a0)
		cmpi.b  #$02,$0040(a0)
		bcs.s   loc_003F76
		clr.l   $0024(a0)
		move.b  #$26,$0041(a0)
		moveq.l #$58,d0
		jmp     sub_002EE8(pc)
loc_003F24:
		bclr.b  #$01,$0059(a0)
		bclr.b  #$00,$0046(a0)
		bne.s   loc_003EDC
		addq.b  #$01,$0040(a0)
		cmpi.b  #$01,$0040(a0)
		bne.s   loc_003F58
		bclr.b  #$02,$004B(a0)
		beq.s   loc_003F58
		moveq.l #$00,d7
		move.b  $0056(a0),d7
		clr.b   $0056(a0)
		jsr     sub_00352E(pc)
		bne.w   loc_0033E4
loc_003F58:
		moveq.l #$a3,d7
		jsr     sub_0035D6(pc)
		cmpi.b  #$02,$0040(a0)
		bcs.s   loc_003F76
		move.b  #$0A,$0041(a0)
		clr.l   $0024(a0)
		moveq.l #$54,d0
		jmp     sub_002EE8(pc)
loc_003F76:
		moveq.l #$54,d0
		move.b  $0030(a0),d1
		andi.b  #$01,d1
		add.b   d1,d1
		add.b   d1,d0
		move.w  d0,$0008(a0)
		clr.b   $000A(a0)
		neg.l   $0024(a0)
		move.l  $0024(a0),d0
		asr.l   #$01,d0
		move.l  d0,$0024(a0)
		move.b  #$01,$0051(a0)
		rts
