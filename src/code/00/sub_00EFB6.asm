; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00EFB6: 00EFB6-00F038 (confirmed: executed in the CDL runs)

sub_00EFB6:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00EFD8
		bset.b  #$02,$0001(a0)
		moveq.l #$00,d0
		jsr     sub_0096C0(pc)
		move.w  #$0401,$000C(a0)
		btst.b  #$01,$0031(a0)
		bne.s   loc_00F00E
loc_00EFD8:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00F020
		btst.b  #$01,$0031(a0)
		bne.s   loc_00F022
		move.w  #$0500,d6
		jsr     sub_0097FE(pc)
		jsr     sub_009E68(pc)
		movea.w $0042(a0),a1
		move.w  $0010(a1),d0
		sub.w   $0010(a0),d0
		bpl.s   loc_00F002
		neg.w   d0
loc_00F002:
		cmpi.w  #$0040,d0
		bcc.s   loc_00F020
		bset.b  #$01,$0031(a0)
loc_00F00E:
		neg.l   $001C(a0)
		move.b  #$0C,$0050(a0)
		move.l  #$FFFE0000,$0020(a0)
loc_00F020:
		rts
loc_00F022:
		tst.b   $0050(a0)
		bne.s   loc_00F030
		move.w  #$0100,$0030(a0)
		rts
loc_00F030:
		subq.b  #$01,$0050(a0)
		jmp     sub_009E68(pc)
