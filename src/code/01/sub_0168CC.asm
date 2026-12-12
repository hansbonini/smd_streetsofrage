; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0168CC: 0168CC-016A1A (traced: reached by the static sweep)

sub_0168CC:
		movea.w $0064(a0),a1
		tst.b   $0063(a0)
		beq.w   loc_016A04
		move.b  $0062(a0),d7
		cmpi.b  #$57,(a0)
		bne.s   loc_01694A
		cmpi.b  #$2D,d7
		bhi.w   loc_016A04
		beq.s   loc_016936
		cmpi.b  #$29,d7
		bcc.s   loc_0168FE
		tst.w   $0032(a1)
		bne.s   loc_0168FE
		bclr.b  #$01,$0059(a1)
loc_0168FE:
		cmpi.b  #$29,d7
		beq.s   loc_016914
		cmpi.b  #$27,d7
		bne.w   loc_016968
		clr.l   $0024(a1)
		bra.w   loc_016968
loc_016914:
		move.b  #$01,$007C(a1)
		move.b  #$01,$007D(a1)
		move.b  $004A(a0),$0034(a0)
		subq.b  #$08,$0062(a0)
		subq.b  #$01,$0063(a0)
		addq.w  #$0001,$0014(a0)
		bra.w   loc_016968
loc_016936:
		move.w  #$0034,$0008(a0)
		moveq.l #$00,d3
		moveq.l #$18,d6
		move.w  #$FFFC,$0024(a0)
		bra.w   loc_0169E2
loc_01694A:
		cmpi.b  #$2D,d7
		beq.w   loc_0169D8
		cmpi.b  #$29,d7
		bhi.w   loc_016A04
		beq.s   loc_0169CC
		cmpi.b  #$21,d7
		bne.s   loc_016968
		subi.w  #$000C,$0008(a0)
loc_016968:
		move.w  $004C(a0),d4
		cmp.w   $0018(a0),d4
		beq.s   loc_01697A
		addq.w  #$0002,$0024(a0)
		bra.w   loc_016A04
loc_01697A:
		subq.b  #$01,$0063(a0)
		beq.s   loc_0169BA
		cmpi.b  #$01,$0063(a0)
		beq.s   loc_016994
		move.w  #$FFFE,$0024(a0)
		addq.w  #$0004,$0008(a0)
		bra.s   loc_0169C2
loc_016994:
		jsr     (sub_004D40).l
		asr.w   $001C(a0)
		roxr.w  $001E(a0)
		move.w  #$FFFA,$0024(a0)
		cmpi.b  #$57,(a0)
		beq.s   loc_016A04
		subq.w  #$0004,$0032(a0)
		bgt.s   loc_016A04
		jsr     sub_0166D4(pc)
		bra.s   loc_016A04
loc_0169BA:
		clr.l   $001C(a0)
		clr.l   $0024(a0)
loc_0169C2:
		moveq.l #$a3,d7
		jsr     (sub_01069E).l
		bra.s   loc_016A04
loc_0169CC:
		move.w  #$FFF8,$0024(a0)
		moveq.l #$07,d3
		moveq.l #$20,d6
		bra.s   loc_0169E2
loc_0169D8:
		move.w  #$0020,$0008(a0)
		moveq.l #$00,d3
		moveq.l #$18,d6
loc_0169E2:
		jsr     sub_016886(pc)
		btst.b  #$01,$0009(a1)
		bne.s   loc_0169F8
		neg.w   d1
		neg.w   d3
		bset.b  #$01,$0009(a0)
loc_0169F8:
		add.w   d1,$0010(a0)
		add.w   d2,$0018(a0)
		move.w  d3,$001C(a0)
loc_016A04:
		subq.b  #$01,$0062(a0)
		beq.w   loc_016A10
		jmp     sub_017AB8(pc)
loc_016A10:
		jsr     (sub_0095E8).l
		jmp     loc_01647A(pc)
