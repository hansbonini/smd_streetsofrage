; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00EB2A: 00EB2A-00EB6E (confirmed: executed in the CDL runs)

sub_00EB2A:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00EB50
		bset.b  #$02,$0001(a0)
		jsr     sub_0096EC(pc)
		beq.s   loc_00EB6C
		moveq.l #$00,d0
		jsr     sub_0096C0(pc)
		move.b  #$01,$000D(a0)
		move.w  #$0200,$0064(a0)
loc_00EB50:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00EB6C
		jsr     sub_009E4C(pc)
		jsr     sub_009654(pc)
		jsr     sub_009604(pc)
		beq.w   sub_009E68
		move.w  #$0800,$0030(a0)
loc_00EB6C:
		rts
