; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00E54E: 00E54E-00E5EC (confirmed: executed in the CDL runs)

sub_00E54E:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00E582
		jsr     sub_009654(pc)
		move.l  #$00028000,d2
		cmp.w   $0010(a0),d0
		bgt.s   loc_00E568
		neg.l   d2
loc_00E568:
		move.l  d2,$001C(a0)
		move.l  #$00020000,d2
		move.w  $0062(a0),d1
		cmp.w   $0014(a0),d1
		bgt.s   loc_00E57E
		neg.l   d2
loc_00E57E:
		move.l  d2,$0020(a0)
loc_00E582:
		jsr     sub_00E7B0(pc)
		bne.s   loc_00E5EA
		btst.b  #$01,$0031(a0)
		bne.s   loc_00E5BE
		moveq.l #$00,d5
		jsr     sub_009F6A(pc)
		tst.b   d5
		bne.s   loc_00E5AA
		move.w  $0010(a0),d1
		tst.w   $001C(a0)
		bpl.s   loc_00E5B2
		cmp.w   $0060(a0),d1
		bge.s   loc_00E5EA
loc_00E5AA:
		bset.b  #$01,$0031(a0)
		bra.s   loc_00E5BE
loc_00E5B2:
		cmp.w   $0060(a0),d1
		blt.s   loc_00E5EA
		bset.b  #$01,$0031(a0)
loc_00E5BE:
		moveq.l #$00,d5
		jsr     sub_009FE6(pc)
		tst.b   d5
		beq.s   loc_00E5CC
		neg.w   $0020(a0)
loc_00E5CC:
		move.w  $0014(a0),d1
		tst.w   $0020(a0)
		bpl.s   loc_00E5DE
		cmp.w   $0062(a0),d1
		bcc.s   loc_00E5EA
		bra.s   loc_00E5E4
loc_00E5DE:
		cmp.w   $0062(a0),d1
		bcs.s   loc_00E5EA
loc_00E5E4:
		move.w  #$0800,$0030(a0)
loc_00E5EA:
		rts
