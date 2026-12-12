; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00F0FC: 00F0FC-00F1B0 (confirmed: executed in the CDL runs)

sub_00F0FC:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00F136
		jsr     sub_0096EC(pc)
		beq.w   loc_00F194
		bset.b  #$02,$0001(a0)
		moveq.l #$00,d0
		jsr     sub_0096C0(pc)
		move.b  #$01,$000D(a0)
		move.w  #$0180,$0064(a0)
		move.b  #$02,$0050(a0)
		move.b  #$50,$0051(a0)
		move.b  #$50,$0052(a0)
loc_00F136:
		subq.b  #$01,$0052(a0)
		beq.s   loc_00F1A8
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00F194
		jsr     sub_0097E6(pc)
		beq.s   loc_00F1A8
		movea.w $0042(a0),a1
		move.w  $0008(a0),d0
		move.w  $0008(a1),d1
		andi.w  #$0002,d1
		eor.w   d0,d1
		beq.s   loc_00F164
		bset.b  #$01,$0052(a0)
		bra.s   loc_00F174
loc_00F164:
		bclr.b  #$01,$0052(a0)
		beq.s   loc_00F174
		subq.b  #$01,$0050(a0)
		beq.w   loc_00F1A0
loc_00F174:
		jsr     sub_009654(pc)
		jsr     sub_009E4C(pc)
		jsr     sub_009604(pc)
		beq.s   loc_00F196
		move.b  #$01,$000D(a0)
		bclr.b  #$02,$0001(a0)
		subq.b  #$01,$0051(a0)
		beq.s   loc_00F1A0
loc_00F194:
		rts
loc_00F196:
		bset.b  #$02,$0001(a0)
		jmp     sub_009E68(pc)
loc_00F1A0:
		move.w  #$0800,$0030(a0)
		rts
loc_00F1A8:
		move.w  #$0700,$0030(a0)
		rts
