; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_003D64: 003D64-003E4A (confirmed: executed in the CDL runs)

sub_003D64:
		tst.b   $0045(a0)
		beq.s   loc_003D84
		btst.b  #$05,$0055(a0)
		beq.s   loc_003D84
		btst.b  #$00,$0054(a0)
		beq.s   loc_003D84
		clr.b   $0045(a0)
		move.b  #$01,$0046(a0)
loc_003D84:
		move.b  $0030(a0),d0
		andi.b  #$FE,d0
		cmpi.b  #$56,d0
		beq.s   loc_003DDA
		cmpi.b  #$72,d0
		beq.s   loc_003DDA
		cmpi.b  #$76,d0
		beq.s   loc_003DDA
		cmpi.b  #$80,d0
		beq.s   loc_003DDA
		cmpi.b  #$82,d0
		beq.s   loc_003DDA
		cmpi.b  #$84,d0
		beq.s   loc_003DDA
		cmpi.b  #$88,d0
		beq.s   loc_003DDA
		cmpi.b  #$8C,d0
		beq.s   loc_003DDA
		cmpi.b  #$90,d0
		beq.s   loc_003DDA
		cmpi.b  #$92,d0
		beq.s   loc_003DDA
		cmpi.b  #$94,d0
		beq.s   loc_003DDA
		eori.b  #$52,d0
		beq.s   loc_003DDA
		tst.l   $0024(a0)
		beq.s   loc_003DDC
loc_003DDA:
		rts
loc_003DDC:
		move.w  $004C(a0),d0
		beq.s   loc_003E1C
		movea.w d0,a1
		cmpi.b  #$01,$0000(a1)
		bne.s   loc_003E0C
		movem.l a0,-(a7)
		movea.w a1,a0
		move.b  $0060(a0),d1
		beq.s   loc_003E00
		moveq.l #$30,d0
		jsr     sub_002DE6(pc)
		bra.s   loc_003E06
loc_003E00:
		moveq.l #$02,d0
		jsr     sub_002EE8(pc)
loc_003E06:
		movem.l (a7)+,a0
		bra.s   loc_003E1C
loc_003E0C:
		clr.b   $007D(a0)
		bset.b  #$01,$0037(a0)
		bset.b  #$02,$0037(a1)
loc_003E1C:
		clr.l   $001C(a0)
		move.l  #$00018000,$0024(a0)
		moveq.l #$52,d0
		jsr     sub_002EE8(pc)
		tst.b   $0060(a0)
		beq.s   loc_003E48
		clr.b   $0060(a0)
		move.l  a0,-(a7)
		movea.w $005E(a0),a0
		jsr     sub_00B17E(pc)
		movea.l (a7)+,a0
		clr.w   $005E(a0)
loc_003E48:
		rts
