; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001E0E: 001E0E-001F20 (confirmed: executed in the CDL runs)

sub_001E0E:
		bclr.b  #$03,$004B(a0)
		bne.s   loc_001E1A
		jsr     sub_009494(pc)
loc_001E1A:
		jsr     (sub_0195F6).l
		jsr     sub_004F62(pc)
		bset.b  #$00,$004B(a0)
		bset.b  #$03,$0001(a0)
		move.w  ($FF02).w,d2
		muls.w  #$000A,d2
		lea     data_001F2C(pc),a6
		bclr.b  #$02,$0059(a0)
		beq.s   loc_001E8A
		bclr.b  #$00,$0001(a0)
		move.w  ($E002).w,$0010(a0)
		cmpi.w  #$0007,($FF02).w
		bne.s   loc_001E5E
		addi.w  #$0100,$0010(a0)
loc_001E5E:
		move.w  #$0040,$0014(a0)
		move.w  #$0000,$0018(a0)
		cmpi.w  #$0006,($FF02).w
		bne.s   loc_001E7A
		addi.w  #$0030,$0010(a0)
		bra.s   loc_001E9C
loc_001E7A:
		cmpi.w  #$0005,($FF02).w
		bne.s   loc_001E9C
		addi.w  #$0028,$0014(a0)
		bra.s   loc_001E9C
loc_001E8A:
		move.w  $00(a6,d2.w),$0010(a0)
		move.w  $02(a6,d2.w),$0014(a0)
		move.w  $04(a6,d2.w),$0018(a0)
loc_001E9C:
		cmpa.w  #$B800,a0
		beq.s   loc_001EA8
		subi.w  #$0020,$0014(a0)
loc_001EA8:
		moveq.l #$00,d0
		move.b  $0050(a0),d0
		lsl.w   #$02,d0
		movea.l data_001F20(pc,d0.w),a1
		moveq.l #$00,d1
		cmpa.w  #$B800,a0
		beq.s   loc_001EBE
		moveq.l #$40,d1
loc_001EBE:
		moveq.l #$00,d0
		cmpi.w  #$0007,($FF02).w
		bne.s   loc_001ECA
		moveq.l #$02,d0
loc_001ECA:
		jsr     (sub_00B196).l
		move.b  $06(a6,d2.w),d0
		add.b   d0,$0030(a0)
		move.b  $07(a6,d2.w),d0
		or.b    d0,$0001(a0)
		move.b  $08(a6,d2.w),$0028(a0)
		move.b  #$01,$0051(a0)
		jsr     sub_003A14(pc)
		lea     ($FF21).w,a1
		cmpa.w  #$B800,a0
		beq.s   loc_001EFE
		lea     ($FF24).w,a1
loc_001EFE:
		cmpi.w  #$0007,($FF02).w
		bne.s   loc_001F0A
		clr.b   (a1)
		bra.s   loc_001F12
loc_001F0A:
		move.b  ($FF35).w,d7
		addq.b  #$01,d7
		move.b  d7,(a1)
loc_001F12:
		moveq.l #$50,d7
		jsr     sub_004E6C(pc)
		jsr     sub_004E14(pc)
		jmp     sub_004CD0(pc)
