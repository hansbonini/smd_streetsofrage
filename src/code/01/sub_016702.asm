; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_016702: 016702-016886 (traced: reached by the static sweep)

sub_016702:
		movea.w $0064(a0),a1
		tst.b   $0063(a0)
		beq.w   loc_0167E8
		move.b  $0062(a0),d7
		cmpi.b  #$28,d7
		beq.w   loc_0167C0
		cmpi.b  #$57,(a0)
		bne.s   loc_016748
		cmpi.b  #$26,d7
		bcc.s   loc_016732
		tst.w   $0032(a1)
		bne.s   loc_016732
		bclr.b  #$01,$0059(a1)
loc_016732:
		cmpi.b  #$26,d7
		beq.s   loc_016770
		cmpi.b  #$1B,d7
		bne.w   loc_0167E8
		clr.l   $0024(a1)
		bra.w   loc_0167E8
loc_016748:
		cmpi.b  #$24,d7
		beq.s   loc_0167BC
		cmpi.b  #$20,d7
		bne.w   loc_0167E8
		subq.w  #$0005,$0032(a0)
		bgt.s   loc_016760
		jsr     sub_0166D4(pc)
loc_016760:
		jsr     (sub_004D40).l
		move.w  #$0020,$0008(a0)
		moveq.l #$10,d6
		bra.s   loc_0167C8
loc_016770:
		move.b  #$01,$007C(a1)
		move.b  #$01,$007D(a1)
		move.b  $004A(a0),$0034(a0)
		subi.b  #$0A,$0062(a0)
		subq.b  #$01,$0063(a0)
		subq.w  #$0008,$0018(a0)
		move.l  #$FFFF0000,$001C(a0)
		move.l  #$FFFE0000,$0024(a0)
		addq.w  #$0001,$0014(a0)
		btst.b  #$01,$0009(a0)
		beq.s   loc_0167B4
		subi.w  #$0010,$0010(a0)
		bra.s   loc_016828
loc_0167B4:
		addi.w  #$0010,$0010(a0)
		bra.s   loc_016828
loc_0167BC:
		moveq.l #$08,d6
		bra.s   loc_0167C8
loc_0167C0:
		moveq.l #$00,d6
		move.w  #$0014,$0008(a0)
loc_0167C8:
		jsr     sub_016886(pc)
		subq.b  #$01,$0063(a0)
		btst.b  #$01,$0009(a1)
		beq.s   loc_0167E0
		neg.w   d1
		bset.b  #$01,$0009(a0)
loc_0167E0:
		sub.w   d1,$0010(a0)
		add.w   d2,$0018(a0)
loc_0167E8:
		cmpi.b  #$57,(a0)
		bne.s   loc_0167F8
		cmpi.b  #$1D,$0062(a0)
		bcc.s   loc_016802
		bra.s   loc_01683E
loc_0167F8:
		cmpi.b  #$1D,$0062(a0)
		beq.s   loc_016818
		bcs.s   loc_01683E
loc_016802:
		subq.b  #$01,$0062(a0)
		beq.w   loc_01680E
		jmp     sub_017AB8(pc)
loc_01680E:
		jsr     (sub_0095E8).l
		jmp     loc_01647A(pc)
loc_016818:
		move.l  #$FFFA0000,$001C(a0)
		move.l  #$FFFA0000,$0024(a0)
loc_016828:
		moveq.l #$a3,d7
		jsr     (sub_01069E).l
		btst.b  #$01,$0009(a0)
		beq.s   loc_016802
		neg.l   $001C(a0)
		bra.s   loc_016802
loc_01683E:
		move.w  $004C(a0),d1
		cmp.w   $0018(a0),d1
		bne.s   loc_016868
		tst.l   $001C(a0)
		beq.s   loc_016802
		cmpi.w  #$0018,$0008(a0)
		beq.s   loc_01685E
		cmpi.w  #$001A,$0008(a0)
		bne.s   loc_01686E
loc_01685E:
		clr.l   $001C(a0)
		clr.l   $0024(a0)
		bra.s   loc_016802
loc_016868:
		addq.w  #$0002,$0024(a0)
		bra.s   loc_016802
loc_01686E:
		moveq.l #$18,d0
		jsr     sub_015878(pc)
		move.l  #$FFFD0000,$001C(a0)
		move.l  #$FFFD0000,$0024(a0)
		bra.s   loc_016828
