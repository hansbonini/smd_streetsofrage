; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009E68: 009E68-009F22 (confirmed: executed in the CDL runs)

sub_009E68:
		jsr     sub_00AD2A(pc)
		bne.s   loc_009E7A
		jsr     sub_009F96(pc)
		jsr     sub_00A00E(pc)
		jmp     sub_00973E(pc)
loc_009E7A:
		cmpi.b  #$02,d7
		bne.s   loc_009E84
		addq.w  #$0001,$0010(a0)
loc_009E84:
		cmpi.b  #$03,d7
		bne.s   loc_009E8E
		subq.w  #$0001,$0010(a0)
loc_009E8E:
		moveq.l #$00,d5
		moveq.l #$0A,d1
		moveq.l #$04,d2
		moveq.l #$00,d3
		cmpi.w  #$0006,($FF02).w
		beq.s   loc_009ED4
		tst.l   $001C(a0)
		beq.s   loc_009EAA
		bpl.s   loc_009EAC
		neg.w   d1
		bra.s   loc_009EAC
loc_009EAA:
		moveq.l #$00,d1
loc_009EAC:
		tst.l   $0020(a0)
		beq.s   loc_009EB8
		bpl.s   loc_009EBA
		neg.w   d2
		bra.s   loc_009EBA
loc_009EB8:
		moveq.l #$00,d2
loc_009EBA:
		jsr     sub_00AD30(pc)
		beq.s   loc_009F1A
		tst.w   d6
		beq.s   loc_009F0A
loc_009EC4:
		jsr     sub_009F96(pc)
		jsr     sub_00A00E(pc)
		jsr     sub_003B8A(pc)
		bne.s   loc_009F1A
		rts
loc_009ED4:
		moveq.l #$30,d1
		tst.l   $001C(a0)
		beq.s   loc_009EDE
		bpl.s   loc_009EE4
loc_009EDE:
		tst.l   $0020(a0)
		bmi.s   loc_009EEE
loc_009EE4:
		jsr     sub_00AD18(pc)
		cmpi.w  #$00F0,d6
		bgt.s   loc_009F0A
loc_009EEE:
		tst.l   $001C(a0)
		bpl.s   loc_009EC4
		tst.l   $0020(a0)
		bpl.s   loc_009EC4
		moveq.l #$F6,d1
		moveq.l #$FC,d2
		moveq.l #$00,d3
		jsr     sub_00AD30(pc)
		tst.w   d6
		beq.s   loc_009F0A
		bra.s   loc_009EC4
loc_009F0A:
		cmpi.b  #$07,$0030(a0)
		bne.s   loc_009F1A
		move.w  #$0100,$0030(a0)
		rts
loc_009F1A:
		move.w  #$0700,$0030(a0)
		rts
