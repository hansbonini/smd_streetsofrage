; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00E4F6: 00E4F6-00E54E (confirmed: executed in the CDL runs)

sub_00E4F6:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00E522
		bset.b  #$02,$0001(a0)
		jsr     sub_0096EC(pc)
		beq.s   loc_00E544
		moveq.l #$00,d0
		jsr     sub_0096C0(pc)
		move.b  #$01,$000D(a0)
		move.w  #$0200,$0064(a0)
		move.b  #$60,$0050(a0)
loc_00E522:
		subq.b  #$01,$0050(a0)
		beq.s   loc_00E546
		jsr     sub_00E7B0(pc)
		bne.s   loc_00E544
		jsr     sub_009E4C(pc)
		jsr     sub_009654(pc)
		jsr     sub_009604(pc)
		beq.w   sub_009E68
		move.w  #$0A00,$0030(a0)
loc_00E544:
		rts
loc_00E546:
		move.w  #$0800,$0030(a0)
		rts
