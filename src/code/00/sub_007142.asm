; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007142: 007142-0071C4 (confirmed: executed in the CDL runs)

sub_007142:
		jsr     sub_006AD0(pc)
		beq.s   loc_0071B8
		cmpi.b  #$05,d7
		beq.s   loc_00715A
		cmpi.b  #$03,d7
		beq.s   loc_0071BA
		cmpi.b  #$02,d7
		bne.s   loc_0071B8
loc_00715A:
		andi.b  #$FE,$003A(a0)
		moveq.l #$C4,d7
		jsr     sub_006ACA(pc)
		jsr     sub_007E54(pc)
		moveq.l #$03,d2
		moveq.l #$06,d5
		move.w  $0018(a0),d4
		addi.w  #$FFDC,d4
loc_007176:
		jsr     sub_007EEA(pc)
		bne.s   loc_0071B4
		move.b  #$18,$0000(a6)
		move.b  #$01,$000B(a6)
		move.w  $0010(a0),$0010(a6)
		move.w  $0014(a0),$0014(a6)
		move.w  d4,$0018(a6)
		move.w  d5,d3
		move.w  data_0071D4(pc,d3.w),$0024(a6)
		add.w   d3,d3
		add.w   d6,d3
		move.w  data_0071C4(pc,d3.w),$001C(a6)
		subq.w  #$0002,d5
		addi.w  #$000C,d4
		dbf     d2,loc_007176
loc_0071B4:
		jmp     sub_006C6E(pc)
loc_0071B8:
		rts
loc_0071BA:
		clr.w   $007E(a1)
		clr.b   $007C(a1)
		rts
