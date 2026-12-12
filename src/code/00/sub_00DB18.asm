; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00DB18: 00DB18-00DBC8 (confirmed: executed in the CDL runs)

sub_00DB18:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00DB36
		move.w  $003E(a0),$005A(a0)
		bclr.b  #$02,$0001(a0)
		moveq.l #$00,d0
		move.l  d0,$001C(a0)
		move.l  d0,$0020(a0)
loc_00DB36:
		move.b  #$01,$0044(a0)
		movea.w $003E(a0),a1
		lea     data_00DBC8(pc),a2
		moveq.l #$00,d1
		move.b  $0050(a1),d1
		move.b  $00(a2,d1.w),d1
		moveq.l #$18,d0
		btst.b  #$01,$0009(a1)
		beq.s   loc_00DB5C
		moveq.l #$1A,d0
		neg.w   d1
loc_00DB5C:
		move.w  d0,$0008(a0)
		move.b  #$00,$000A(a0)
		jsr     sub_009328(pc)
		add.w   d1,$0010(a1)
		subq.w  #$0001,$0014(a1)
		movea.w $003E(a0),a1
		move.b  $0030(a1),d0
		andi.b  #$FE,d0
		cmpi.b  #$7A,d0
		beq.s   loc_00DB92
		cmpi.b  #$7C,d0
		beq.s   loc_00DB92
		cmpi.b  #$7E,d0
		beq.s   loc_00DB92
		bra.s   loc_00DBC0
loc_00DB92:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00DBB4
		jsr     sub_009E68(pc)
		movea.w $003E(a0),a1
		cmpi.b  #$08,$007D(a1)
		bne.s   loc_00DBB2
		move.w  #$0500,$0030(a0)
		jmp     sub_00A04A(pc)
loc_00DBB2:
		rts
loc_00DBB4:
		movea.w $005A(a0),a1
		move.b  #$05,$007D(a1)
		rts
loc_00DBC0:
		move.w  #$0100,$0030(a0)
		rts
