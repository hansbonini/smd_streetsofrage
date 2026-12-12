; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0074A6: 0074A6-00752C (traced: reached by the static sweep)

sub_0074A6:
		jsr     sub_006AD0(pc)
		beq.s   loc_007520
		cmpi.b  #$05,d7
		beq.s   loc_0074BE
		cmpi.b  #$03,d7
		beq.s   loc_007522
		cmpi.b  #$02,d7
		bne.s   loc_007520
loc_0074BE:
		andi.b  #$FE,$003A(a0)
		moveq.l #$C1,d7
		jsr     sub_006ACA(pc)
		jsr     sub_007E54(pc)
		move.b  #$02,$0030(a0)
		move.w  #$FFFC,$0024(a0)
		move.w  data_00752C(pc,d6.w),$001C(a0)
		moveq.l #$02,d0
		movea.l $0004(a0),a1
		jsr     sub_00B1A2(pc)
		jsr     sub_007EEA(pc)
		bne.s   loc_007520
		move.b  #$1D,$0000(a6)
		move.w  $0010(a0),$0010(a6)
		move.w  $0014(a0),$0014(a6)
		move.w  $0018(a0),$0018(a6)
		addi.w  #$FFE0,$0018(a6)
		move.w  #$FFFA,$0024(a6)
		move.w  data_007530(pc,d6.w),$001C(a6)
		move.b  #$04,$000B(a6)
loc_007520:
		rts
loc_007522:
		clr.w   $007E(a1)
		clr.b   $007C(a1)
		rts
