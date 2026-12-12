; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00DF0A: 00DF0A-00DF52 (confirmed: executed in the CDL runs)

sub_00DF0A:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00DF2A
		jsr     sub_0092AC(pc)
		bne.s   loc_00DF48
		moveq.l #$14,d0
		jsr     sub_0096C0(pc)
		move.w  #$0303,$000C(a0)
		move.b  #$03,$0050(a0)
loc_00DF2A:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00DF48
		bne.s   loc_00DF4A
		cmpi.b  #$06,$000A(a0)
		bne.s   loc_00DF48
		move.b  #$00,$000A(a0)
		subq.b  #$01,$0050(a0)
		bne.s   loc_00DF48
		bra.s   loc_00DF4A
loc_00DF48:
		rts
loc_00DF4A:
		move.w  #$0100,$0030(a0)
		rts
