; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00E01E: 00E01E-00E07C (confirmed: executed in the CDL runs)

sub_00E01E:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00E050
		jsr     sub_0096EC(pc)
		beq.s   loc_00E06A
		move.b  #$50,$0050(a0)
		move.w  #$0280,$0064(a0)
		bset.b  #$02,$0001(a0)
		moveq.l #$00,d0
		jsr     sub_0096C0(pc)
		move.b  #$01,$000A(a0)
		move.b  #$01,$000D(a0)
loc_00E050:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00E06A
		subq.b  #$01,$0050(a0)
		beq.s   loc_00E074
		jsr     sub_009654(pc)
		jsr     sub_009604(pc)
		bne.s   loc_00E06C
		jmp     sub_009E68(pc)
loc_00E06A:
		rts
loc_00E06C:
		move.w  #$0B00,$0030(a0)
		rts
loc_00E074:
		move.w  #$0C00,$0030(a0)
		rts
