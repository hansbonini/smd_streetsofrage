; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017320: 017320-0173A0 (traced: reached by the static sweep)

sub_017320:
		jsr     (sub_00AA22).l
		cmpi.b  #$03,d7
		bne.s   loc_017330
		clr.b   $007C(a1)
loc_017330:
		cmpi.w  #$0001,d7
		bne.s   loc_01733C
		move.b  #$01,$007D(a1)
loc_01733C:
		cmpi.b  #$02,d7
		beq.w   loc_017286
		move.l  #$00007000,d1
		cmpi.w  #$0040,$0008(a0)
		bne.s   loc_017354
		neg.l   d1
loc_017354:
		add.l   d1,$001C(a0)
		move.w  $0014(a0),d1
		sub.w   $0052(a0),d1
		bpl.s   loc_017364
		neg.w   d1
loc_017364:
		cmpi.w  #$0004,d1
		bcs.s   loc_017384
		tst.b   $0061(a0)
		beq.s   loc_01737A
		subi.l  #$00003000,$0020(a0)
		bra.s   loc_017388
loc_01737A:
		addi.l  #$00003000,$0020(a0)
		bra.s   loc_017388
loc_017384:
		clr.l   $0020(a0)
loc_017388:
		move.w  $0028(a0),d1
		cmpi.w  #$FF80,d1
		blt.w   loc_0171F6
		cmpi.w  #$02C0,d1
		bge.w   loc_0171F6
		jmp     sub_017AB8(pc)
