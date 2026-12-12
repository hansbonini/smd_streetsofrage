; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00DDE6: 00DDE6-00DE78 (confirmed: executed in the CDL runs)

sub_00DDE6:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00DE30
		bset.b  #$07,$0048(a0)
		moveq.l #$00,d0
		jsr     sub_0096C0(pc)
		move.w  #$0002,$0008(a0)
		move.w  #$0000,$0014(a0)
		jsr     (sub_000E46).l
		move.b  #$54,$0000(a1)
		jsr     sub_009328(pc)
		addq.w  #$0001,$0014(a1)
		move.w  a0,$003E(a1)
		addi.w  #$0020,$0010(a0)
		subi.w  #$0012,$0018(a0)
		bset.b  #$06,$0001(a0)
loc_00DE30:
		btst.b  #$02,$0031(a0)
		beq.s   loc_00DE76
		bset.b  #$03,$0031(a0)
		bne.s   loc_00DE58
		move.w  #$0001,$0024(a0)
		bset.b  #$02,$0001(a0)
		bclr.b  #$07,$0048(a0)
		move.w  #$0003,$0014(a0)
loc_00DE58:
		jsr     sub_00B21E(pc)
		jsr     sub_00AD2A(pc)
		beq.s   loc_00DE76
		move.w  d6,$0018(a0)
		bclr.b  #$06,$0001(a0)
		clr.b   $0040(a0)
		move.w  #$0100,$0030(a0)
loc_00DE76:
		rts
