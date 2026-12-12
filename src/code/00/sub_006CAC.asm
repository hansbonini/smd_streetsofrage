; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006CAC: 006CAC-006D0A (confirmed: executed in the CDL runs)

sub_006CAC:
		jsr     sub_006AD0(pc)
		beq.s   loc_006CFE
		cmpi.b  #$05,d7
		beq.s   loc_006CC4
		cmpi.b  #$03,d7
		beq.s   loc_006D00
		cmpi.b  #$02,d7
		bne.s   loc_006CFE
loc_006CC4:
		andi.b  #$FE,$003A(a0)
		jsr     sub_007E54(pc)
		move.w  data_006D0A(pc,d6.w),$001C(a0)
		addq.w  #$0002,d6
		move.w  d6,d0
		movea.l $0004(a0),a1
		jsr     sub_00B1A2(pc)
		move.w  #$FFF7,$0024(a0)
		move.b  #$02,$0030(a0)
		move.b  #$18,$0047(a0)
		bset.b  #$02,$0001(a0)
		moveq.l #$C1,d7
		jmp     sub_006ACA(pc)
loc_006CFE:
		rts
loc_006D00:
		clr.w   $007E(a1)
		clr.b   $007C(a1)
		rts
