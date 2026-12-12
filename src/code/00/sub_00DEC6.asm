; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00DEC6: 00DEC6-00DF0A (confirmed: executed in the CDL runs)

sub_00DEC6:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00DEF0
		bset.b  #$02,$0001(a0)
		moveq.l #$00,d0
		move.w  d0,$0068(a0)
		jsr     sub_0096C0(pc)
		move.w  #$0301,$000C(a0)
		move.w  #$0020,$0066(a0)
		move.w  #$0500,$0064(a0)
loc_00DEF0:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00DF08
		jsr     sub_009654(pc)
		jsr     sub_009604(pc)
		beq.w   sub_009E68
		move.w  #$1100,$0030(a0)
loc_00DF08:
		rts
