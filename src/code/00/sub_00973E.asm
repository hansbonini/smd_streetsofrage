; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00973E: 00973E-0097CE (confirmed: executed in the CDL runs)

sub_00973E:
		addi.l  #$00012000,$0024(a0)
		btst.b  #$07,$0025(a0)
		bne.s   loc_009760
		cmpi.l  #$00100000,$0024(a0)
		bcs.s   loc_009760
		move.l  #$00100000,$0024(a0)
loc_009760:
		move.l  $0024(a0),d0
		add.l   d0,$0018(a0)
		jsr     sub_00AD2A(pc)
		bne.s   loc_00979C
		cmpi.w  #$0100,d6
		blt.s   loc_00977A
		bset.b  #$04,$0001(a0)
loc_00977A:
		cmpi.w  #$00FC,$0018(a0)
		blt.s   loc_009798
loc_009782:
		cmpi.b  #$28,$0000(a0)
		beq.s   loc_009798
		jsr     sub_00997E(pc)
		jsr     sub_0095E8(pc)
		move.w  #$0600,$0030(a0)
loc_009798:
		moveq.l #$00,d0
		rts
loc_00979C:
		move.w  $0018(a0),d0
		cmpi.w  #$00FC,d0
		bgt.s   loc_009782
		move.w  $0008(a0),d1
		bclr.l  #$01,d1
		cmpi.w  #$0004,d1
		bne.s   loc_0097BC
		sub.w   d6,d0
		cmpi.w  #$000E,d0
		bcc.s   loc_0097C8
loc_0097BC:
		move.w  d6,$0018(a0)
		tst.w   d6
		beq.s   loc_009782
		moveq.l #$01,d0
		rts
loc_0097C8:
		tst.w   d6
		beq.s   loc_009782
		bra.s   loc_009798
