; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0175BA: 0175BA-017682 (traced: reached by the static sweep)

sub_0175BA:
		andi.b  #$01,$0037(a0)
		jsr     sub_01753A(pc)
		bclr.b  #$00,$004B(a0)
		jsr     sub_017AF6(pc)
		jsr     sub_017C36(pc)
		jsr     sub_017CF2(pc)
		jsr     sub_017B52(pc)
		tst.b   $0067(a0)
		bne.w   loc_017672
		move.l  #$00008000,$001C(a0)
		cmpi.b  #$02,$005D(a0)
		bne.s   loc_0175FA
		move.l  #$00010000,$001C(a0)
loc_0175FA:
		btst.b  #$01,$0009(a0)
		beq.s   loc_01760E
		tst.b   $0060(a0)
		beq.s   loc_01765E
		not.w   $001C(a0)
		bra.s   loc_017614
loc_01760E:
		tst.b   $0060(a0)
		bne.s   loc_01765E
loc_017614:
		cmpi.w  #$0050,$0052(a0)
		bcs.s   loc_017630
		cmpi.w  #$0060,$0052(a0)
		bcc.s   loc_017628
		moveq.l #$00,d0
		bra.s   loc_01763E
loc_017628:
		move.l  #$00008000,d0
		bra.s   loc_017636
loc_017630:
		move.l  #$FFFF8000,d0
loc_017636:
		tst.b   $0061(a0)
		beq.s   loc_01763E
		neg.l   d0
loc_01763E:
		move.l  d0,$0020(a0)
		cmpi.w  #$00B0,$0050(a0)
		bcs.s   loc_01764E
		jmp     loc_017744(pc)
loc_01764E:
		moveq.l #$24,d0
		move.b  #$05,$0068(a0)
		addq.b  #$01,$0030(a0)
		jmp     loc_017A24(pc)
loc_01765E:
		jsr     sub_017B42(pc)
		addq.b  #$01,$0067(a0)
		move.b  #$0A,$0068(a0)
		moveq.l #$30,d0
		jmp     sub_01588A(pc)
loc_017672:
		subq.b  #$01,$0068(a0)
		beq.s   loc_01767A
		rts
loc_01767A:
		clr.b   $0067(a0)
		jmp     sub_015888(pc)
