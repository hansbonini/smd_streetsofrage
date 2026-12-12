; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00795A: 00795A-0079FA (confirmed: executed in the CDL runs)

sub_00795A:
		jsr     sub_00AA22(pc)
		beq.w   loc_0079F8
		cmpi.b  #$05,d7
		beq.s   loc_007978
		cmpi.b  #$03,d7
		beq.w   loc_0079F0
		cmpi.b  #$02,d7
		bne.w   loc_0079F8
loc_007978:
		andi.b  #$FE,$003A(a0)
		moveq.l #$C2,d7
		jsr     sub_006ACA(pc)
		jsr     sub_007E54(pc)
		move.b  #$14,$0047(a0)
		bset.b  #$02,$0001(a0)
		move.b  #$02,$0030(a0)
		move.w  $0010(a0),d4
		subi.w  #$0010,d4
		move.w  $0014(a0),d5
		addq.w  #$0008,d5
		move.w  $0018(a0),d6
		moveq.l #$07,d3
		lea     data_0079FE(pc),a2
loc_0079B2:
		jsr     sub_007EBE(pc)
		bne.s   loc_0079F0
		subq.w  #$0008,d6
		move.b  #$41,$0000(a6)
		move.w  d4,$0010(a6)
		move.w  d5,$0014(a6)
		move.w  d6,$0018(a6)
		move.l  (a2)+,$001C(a6)
		move.l  (a2)+,$0024(a6)
		move.b  (a2)+,$000B(a6)
		moveq.l #$00,d0
		move.b  (a2)+,d0
		move.b  data_0079FA(pc,d0.w),d0
		add.w   d0,$0010(a6)
		bset.b  #$02,$0001(a6)
		dbf     d3,loc_0079B2
		rts
loc_0079F0:
		clr.w   $007E(a1)
		clr.b   $007C(a1)
loc_0079F8:
		rts
