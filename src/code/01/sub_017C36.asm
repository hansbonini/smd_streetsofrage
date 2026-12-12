; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017C36: 017C36-017CF2 (traced: reached by the static sweep)

sub_017C36:
		tst.b   $006D(a0)
		bne.s   loc_017C44
		moveq.l #$00,d1
		move.b  $006C(a0),d1
		bne.s   loc_017C4A
loc_017C44:
		clr.b   $006C(a0)
		rts
loc_017C4A:
		moveq.l #$B2,d7
		movea.w $0070(a0),a1
		jsr     sub_017B42(pc)
		clr.b   $006C(a0)
		sub.w   d1,$0032(a0)
		bgt.s   loc_017C64
		jsr     sub_0166D4(pc)
		bra.s   loc_017C92
loc_017C64:
		jsr     (sub_01069E).l
		bclr.b  #$00,$0037(a0)
		bne.s   loc_017C8C
		move.w  $004C(a0),d4
		cmp.w   $0018(a0),d4
		bne.s   loc_017C8C
		moveq.l #$08,d0
		tst.b   $0066(a0)
		beq.s   loc_017CB4
		moveq.l #$08,d0
		movea.w $0064(a0),a1
		bra.s   loc_017CB4
loc_017C8C:
		tst.b   $0066(a0)
		beq.s   loc_017C9C
loc_017C92:
		clr.b   $0066(a0)
		bset.b  #$01,$0037(a0)
loc_017C9C:
		moveq.l #$1E,d0
		move.l  #$FFFB0000,$001C(a0)
		move.l  #$FFFB0000,$0024(a0)
		move.b  #$02,$0063(a0)
loc_017CB4:
		move.b  d0,$0062(a0)
		move.b  #$03,$0030(a0)
		clr.b   $0067(a0)
		move.w  #$0008,$0008(a0)
		move.w  $0010(a1),d0
		sub.w   $0010(a0),d0
		bpl.s   loc_017CDC
		bset.b  #$01,$0009(a0)
		neg.l   $001C(a0)
loc_017CDC:
		btst.b  #$02,$0066(a0)
		beq.s   loc_017CEA
		bchg.b  #$01,$0009(a0)
loc_017CEA:
		jsr     sub_017AB8(pc)
		jmp     loc_015896(pc)
