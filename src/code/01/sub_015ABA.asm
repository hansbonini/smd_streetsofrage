; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_015ABA: 015ABA-015BE0 (traced: reached by the static sweep)

sub_015ABA:
		addq.b  #$01,$0078(a0)
		move.b  $0078(a0),d1
		cmpi.b  #$04,d1
		bhi.s   loc_015AF4
		bne.s   loc_015AF2
		move.l  #$00010000,$0020(a0)
		tst.b   $0061(a0)
		beq.s   loc_015ADC
		neg.l   $0020(a0)
loc_015ADC:
		move.l  #$FFF8C000,$0024(a0)
		jsr     sub_017942(pc)
		moveq.l #$a0,d7
		jsr     (sub_01069E).l
		bra.s   loc_015B06
loc_015AF2:
		rts
loc_015AF4:
		move.w  $0018(a0),d1
		cmp.w   $004C(a0),d1
		beq.s   loc_015B0A
		addi.l  #$0000C000,$0024(a0)
loc_015B06:
		jmp     sub_017AB8(pc)
loc_015B0A:
		moveq.l #$a1,d7
		jsr     (sub_01069E).l
		jsr     sub_017B42(pc)
		moveq.l #$00,d0
		move.b  d0,$0078(a0)
		move.b  d0,$0067(a0)
		move.b  #$01,$0030(a0)
		jmp     sub_01588A(pc)
loc_015B2A:
		cmpi.w  #$0001,d7
		bne.w   loc_015BD8
		tst.b   $0077(a0)
		bne.w   loc_015B52
		cmpi.b  #$03,$0067(a0)
		beq.s   loc_015B52
		move.w  $004C(a0),d1
		cmp.w   $0018(a0),d1
		beq.s   loc_015B68
		cmp.w   $0018(a1),d1
		beq.s   loc_015B5A
loc_015B52:
		clr.b   $007C(a1)
		bra.w   loc_015BD8
loc_015B5A:
		move.b  #$F8,$0078(a0)
		move.l  $004C(a0),$0018(a0)
		bra.s   loc_015B6C
loc_015B68:
		clr.b   $0078(a0)
loc_015B6C:
		clr.b   $0067(a0)
		addq.b  #$01,$0030(a0)
		move.w  a1,$0072(a0)
		move.w  $0010(a0),d1
		sub.w   $0010(a1),d1
		bcc.s   loc_015B8E
		moveq.l #$00,d7
		btst.b  #$01,$0009(a1)
		beq.s   loc_015B98
		bra.s   loc_015BA2
loc_015B8E:
		moveq.l #$01,d7
		btst.b  #$01,$0009(a1)
		beq.s   loc_015BA2
loc_015B98:
		moveq.l #$03,d1
		moveq.l #$34,d0
		move.w  #$0018,d2
		bra.s   loc_015BAC
loc_015BA2:
		move.b  #$02,d1
		moveq.l #$30,d0
		move.w  #$002C,d2
loc_015BAC:
		move.b  d1,$007D(a1)
		move.b  d1,$0079(a0)
		move.l  $0014(a0),$0014(a1)
		move.l  $004C(a0),$0018(a1)
		tst.b   d7
		beq.s   loc_015BCA
		bset.l  #$01,d0
		neg.w   d2
loc_015BCA:
		move.w  $0010(a0),d1
		add.w   d2,d1
		move.w  d1,$0010(a1)
		jmp     loc_01589C(pc)
loc_015BD8:
		lea     jtbl_015BE0(pc),a5
		jmp     loc_017A5C(pc)
