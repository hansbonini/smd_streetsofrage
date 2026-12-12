; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017B52: 017B52-017C36 (traced: reached by the static sweep)

sub_017B52:
		movem.w a1,-(a7)
		jsr     (sub_00AA22).l
		movem.w (a7)+,a6
		beq.s   loc_017B82
		cmpi.b  #$01,d7
		bcs.s   loc_017B82
		beq.s   loc_017B86
		cmpi.b  #$03,d7
		bcs.w   loc_017C14
		beq.s   loc_017B8C
		cmpi.b  #$05,d7
		bcs.s   loc_017B7C
		beq.s   loc_017BCE
loc_017B7C:
		bclr.b  #$00,$0066(a0)
loc_017B82:
		movea.w a6,a1
		rts
loc_017B86:
		clr.b   $007D(a1)
		rts
loc_017B8C:
		bset.b  #$00,$0066(a0)
		bne.s   loc_017B9A
		move.w  a1,$0064(a0)
loc_017B98:
		rts
loc_017B9A:
		cmpa.w  a6,a1
		beq.s   loc_017B98
		clr.b   $007C(a1)
		clr.b   $007D(a1)
		movea.w $0064(a0),a1
		rts
loc_017BAC:
		move.l  $004C(a0),d4
		cmp.l   $0018(a0),d4
		bne.s   loc_017B98
		move.w  $0052(a1),$0070(a0)
		move.b  #$09,$0030(a0)
		move.b  #$1E,$0062(a0)
		addq.w  #$0004,a7
		jmp     sub_015868(pc)
loc_017BCE:
		tst.b   $0062(a0)
		bne.s   loc_017C2A
		tst.b   $006D(a0)
		bne.s   loc_017C2C
		cmpa.w  #$C900,a1
		bcs.s   loc_017BF4
		cmpi.b  #$0C,(a1)
		beq.s   loc_017BAC
		move.b  $0034(a1),$006C(a0)
		move.w  $0052(a1),$0070(a0)
		bra.s   loc_017C00
loc_017BF4:
		move.b  #$01,$006C(a0)
		move.w  $003E(a1),$0070(a0)
loc_017C00:
		bset.b  #$00,$0037(a0)
		move.w  d7,-(a7)
		moveq.l #$B2,d7
		jsr     (sub_01069E).l
		move.w  (a7)+,d7
		rts
loc_017C14:
		tst.b   $0062(a0)
		bne.s   loc_017C2A
		tst.b   $006D(a0)
		bne.s   loc_017C2C
		move.b  $0034(a1),$006C(a0)
		move.w  a1,$0070(a0)
loc_017C2A:
		rts
loc_017C2C:
		clr.b   $007C(a1)
		clr.b   $007D(a1)
		rts
