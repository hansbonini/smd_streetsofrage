; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00E952: 00E952-00EA5C (confirmed: executed in the CDL runs)

sub_00E952:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00E9A8
		bset.b  #$07,$0048(a0)
		andi.b  #$EE,$0001(a0)
		move.w  #$0000,$0014(a0)
		move.w  #$FFED,$0024(a0)
		moveq.l #$1C,d0
		jsr     sub_0096C0(pc)
		addi.w  #$0034,$0018(a0)
		btst.b  #$06,$0040(a0)
		beq.s   loc_00E9A8
		move.w  #$FFF0,$0018(a0)
		move.w  #$0000,$0024(a0)
		jsr     sub_0104D8(pc)
		andi.w  #$007F,d0
		addi.w  #$0350,d0
		move.w  d0,$0010(a0)
		move.w  #$0004,$0014(a0)
loc_00E9A8:
		btst.b  #$06,$0040(a0)
		bne.s   loc_00E9FE
		btst.b  #$03,$0031(a0)
		bne.s   loc_00E9E4
		move.w  ($E002).w,d0
		addi.w  #$0080,d0
		btst.b  #$05,$0040(a0)
		bne.s   loc_00E9CC
		addi.w  #$0080,d0
loc_00E9CC:
		cmp.w   $0010(a0),d0
		bcs.w   loc_00EA5A
		bset.b  #$03,$0031(a0)
		move.b  #$05,$000A(a0)
		jsr     sub_009E4C(pc)
loc_00E9E4:
		btst.b  #$01,$0031(a0)
		bne.s   loc_00EA1A
		tst.w   $0024(a0)
		bmi.s   loc_00EA1A
		bset.b  #$01,$0031(a0)
		ori.b   #$14,$0001(a0)
loc_00E9FE:
		btst.b  #$02,$0001(a0)
		beq.s   loc_00EA1A
		bset.b  #$02,$0031(a0)
		cmpi.b  #$05,$000A(a0)
		bne.s   loc_00EA1A
		bclr.b  #$02,$0001(a0)
loc_00EA1A:
		addi.l  #$00012000,$0024(a0)
		move.l  $0024(a0),d0
		add.l   d0,$0018(a0)
		tst.l   $0024(a0)
		bmi.s   loc_00EA5A
		addq.w  #$0002,$0014(a0)
		jsr     sub_00AD2A(pc)
		beq.s   loc_00EA5A
		move.w  d6,$0018(a0)
		bclr.b  #$07,$0048(a0)
		moveq.l #$a1,d7
		jsr     sub_01069E(pc)
		moveq.l #$00,d0
		move.b  d0,$0040(a0)
		move.l  d0,$0024(a0)
		move.w  #$0E00,$0030(a0)
loc_00EA5A:
		rts
