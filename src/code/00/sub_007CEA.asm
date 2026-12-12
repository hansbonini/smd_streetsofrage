; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007CEA: 007CEA-007D46 (confirmed: executed in the CDL runs)

sub_007CEA:
		jsr     sub_006AD0(pc)
		beq.s   loc_007D3A
		cmpi.b  #$05,d7
		beq.s   loc_007D02
		cmpi.b  #$03,d7
		beq.s   loc_007D3C
		cmpi.b  #$02,d7
		bne.s   loc_007D3A
loc_007D02:
		andi.b  #$FE,$003A(a0)
		jsr     sub_007E54(pc)
		move.w  data_007D46(pc,d6.w),$001C(a0)
		moveq.l #$02,d0
		movea.l $0004(a0),a1
		jsr     sub_00B1A2(pc)
		move.w  #$FFF9,$0024(a0)
		move.b  #$02,$0030(a0)
		move.b  #$18,$0047(a0)
		bset.b  #$02,$0001(a0)
		moveq.l #$C1,d7
		jsr     sub_006ACA(pc)
loc_007D3A:
		rts
loc_007D3C:
		clr.w   $007E(a1)
		clr.b   $007C(a1)
		rts
