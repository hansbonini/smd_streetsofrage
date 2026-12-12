; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_015D0C: 015D0C-015E84 (traced: reached by the static sweep)

sub_015D0C:
		andi.b  #$01,$0037(a0)
		move.b  $004A(a0),$0034(a0)
		movea.w $0072(a0),a1
		jsr     sub_0179F8(pc)
		jsr     sub_017A94(pc)
		jsr     sub_017B2C(pc)
		jsr     sub_017C36(pc)
		jsr     sub_017CF2(pc)
		jsr     sub_017B52(pc)
		btst.b  #$01,$007B(a0)
		bne.w   loc_015E06
		cmpi.w  #$0001,d7
		bne.s   loc_015D4A
		move.b  #$01,$007D(a1)
loc_015D4A:
		addq.b  #$01,$0078(a0)
		move.b  $0078(a0),d1
		cmpi.b  #$2A,d1
		bne.s   loc_015D5C
		jmp     sub_015888(pc)
loc_015D5C:
		cmpi.b  #$2C,d1
		bne.s   loc_015D7C
		tst.b   $005D(a0)
		bne.s   loc_015D6E
		bset.b  #$01,$007B(a0)
loc_015D6E:
		clr.b   $0078(a0)
		move.b  #$01,$0030(a0)
		jmp     sub_015888(pc)
loc_015D7C:
		cmpi.b  #$0A,d1
		beq.s   loc_015D86
		bcc.s   loc_015DBC
		rts
loc_015D86:
		moveq.l #$a0,d7
		jsr     (sub_01069E).l
		move.l  $0014(a1),d0
		sub.l   $0014(a0),d0
		asr.l   #$04,d0
		move.l  d0,$0020(a0)
		move.w  #$FFF6,$0024(a0)
		move.l  #$0002AAAA,$001C(a0)
		tst.b   $0060(a0)
		beq.s   loc_015DB4
		neg.l   $001C(a0)
loc_015DB4:
		moveq.l #$24,d0
		jsr     sub_01588A(pc)
		bra.s   loc_015DE8
loc_015DBC:
		cmpi.b  #$18,d1
		bne.s   loc_015DCA
		moveq.l #$d3,d7
		jsr     (sub_01069E).l
loc_015DCA:
		cmpi.b  #$14,d1
		bne.s   loc_015DD6
		moveq.l #$2C,d0
		jsr     sub_01588A(pc)
loc_015DD6:
		move.w  $004C(a0),d2
		cmp.w   $0018(a0),d2
		beq.s   loc_015DEC
		addi.l  #$0000C000,$0024(a0)
loc_015DE8:
		jmp     sub_017AB8(pc)
loc_015DEC:
		tst.l   $0024(a0)
		beq.s   loc_015E04
		moveq.l #$a1,d7
		jsr     (sub_01069E).l
		jsr     sub_017B42(pc)
		moveq.l #$28,d0
		jmp     sub_01588A(pc)
loc_015E04:
		rts
loc_015E06:
		move.b  $0079(a0),d7
		move.b  d7,$007D(a1)
		addq.b  #$01,$0078(a0)
		move.b  $0078(a0),d6
		cmpi.b  #$16,d6
		bne.s   loc_015E24
		cmpi.b  #$09,d7
		bne.s   loc_015E40
		bra.s   loc_015E30
loc_015E24:
		cmpi.b  #$2E,d6
		bne.s   loc_015E40
		cmpi.b  #$04,d7
		bne.s   loc_015E40
loc_015E30:
		tst.b   $005D(a0)
		bne.s   loc_015E3C
		bclr.b  #$01,$007B(a0)
loc_015E3C:
		jmp     loc_015B0A(pc)
loc_015E40:
		cmpi.b  #$02,d6
		bne.s   loc_015E6E
		cmpi.b  #$02,d7
		beq.s   loc_015E54
		move.b  #$04,d1
		moveq.l #$3C,d0
		bra.s   loc_015E5A
loc_015E54:
		move.b  #$09,d1
		moveq.l #$38,d0
loc_015E5A:
		move.b  d1,$007D(a1)
		move.b  d1,$0079(a0)
		jsr     sub_01588A(pc)
		moveq.l #$d3,d7
		jmp     (sub_01069E).l
loc_015E6E:
		rts
loc_015E70:
		jsr     sub_016AEC(pc)
		jsr     sub_016A1A(pc)
		jsr     sub_0163B0(pc)
		lea     jtbl_015E84(pc),a1
		jmp     loc_015848(pc)
