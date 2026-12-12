; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01659A: 01659A-0166D4 (traced: reached by the static sweep)

sub_01659A:
		movea.w $0064(a0),a1
		tst.b   $0063(a0)
		beq.w   loc_0166BE
		move.b  $0062(a0),d7
		cmpi.b  #$57,(a0)
		bne.s   loc_016620
		cmpi.b  #$24,d7
		bcc.s   loc_0165C2
		tst.w   $0032(a1)
		bne.s   loc_0165C2
		bclr.b  #$01,$0059(a1)
loc_0165C2:
		cmpi.b  #$24,d7
		beq.s   loc_0165FE
		cmpi.b  #$1B,d7
		bne.s   loc_0165D6
		clr.l   $0024(a1)
		bra.w   loc_0166BE
loc_0165D6:
		cmpi.b  #$29,d7
		bcs.w   loc_016660
		bne.w   loc_0166BE
		move.w  #$0034,$0008(a0)
		move.w  #$FFFB,$0024(a0)
		subi.w  #$0030,$0018(a0)
		move.w  #$0000,d0
		move.w  #$0010,d1
		bra.s   loc_016644
loc_0165FE:
		move.b  #$01,$007C(a1)
		move.b  #$01,$007D(a1)
		move.b  $004A(a0),$0034(a0)
		subq.b  #$08,$0062(a0)
		subq.b  #$01,$0063(a0)
		addq.w  #$0001,$0014(a0)
		bra.w   loc_016660
loc_016620:
		cmpi.b  #$29,d7
		bcs.s   loc_016660
		bne.w   loc_0166BE
		move.w  #$0020,$0008(a0)
		move.w  #$FFFB,$0024(a0)
		subi.w  #$0040,$0018(a0)
		move.w  #$0008,d0
		move.w  #$0020,d1
loc_016644:
		btst.b  #$01,$0009(a1)
		beq.s   loc_016656
		neg.w   d0
		neg.w   d1
		bset.b  #$01,$0009(a0)
loc_016656:
		move.w  d0,$001C(a0)
		add.w   d1,$0010(a0)
		bra.s   loc_0166BE
loc_016660:
		move.w  $004C(a0),d2
		cmp.w   $0018(a0),d2
		beq.s   loc_016670
		addq.w  #$0002,$0024(a0)
		bra.s   loc_0166BE
loc_016670:
		subq.b  #$01,$0063(a0)
		beq.s   loc_0166AE
		cmpi.b  #$01,$0063(a0)
		beq.s   loc_016690
		move.w  #$FFF8,$0024(a0)
		subq.w  #$0008,$0008(a0)
loc_016688:
		jsr     (sub_004D40).l
		bra.s   loc_0166BE
loc_016690:
		asr.w   $001C(a0)
		roxr.w  $001E(a0)
		move.w  #$FFFE,$0024(a0)
		cmpi.b  #$57,(a0)
		beq.s   loc_016688
		subq.w  #$0004,$0032(a0)
		bgt.s   loc_0166B6
		bsr.s   sub_0166D4
		bra.s   loc_0166BE
loc_0166AE:
		clr.l   $001C(a0)
		clr.l   $0024(a0)
loc_0166B6:
		moveq.l #$a3,d7
		jsr     (sub_01069E).l
loc_0166BE:
		subq.b  #$01,$0062(a0)
		beq.w   loc_0166CA
		jmp     sub_017AB8(pc)
loc_0166CA:
		jsr     (sub_0095E8).l
		jmp     loc_01647A(pc)
