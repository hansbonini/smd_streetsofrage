; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006FEE: 006FEE-00702C (confirmed: executed in the CDL runs)

sub_006FEE:
		jsr     sub_00708A(pc)
		moveq.l #$06,d6
		lea     data_00702C(pc),a1
loc_006FF8:
		jsr     sub_007EEA(pc)
		beq.s   loc_007004
		jsr     sub_007E92(pc)
		bne.s   loc_007020
loc_007004:
		move.b  #$17,$0000(a6)
		move.b  #$01,$000B(a6)
		move.w  (a1)+,$0010(a6)
		move.w  (a1)+,$0014(a6)
		move.w  (a1)+,$0018(a6)
		dbf     d6,loc_006FF8
loc_007020:
		move.w  #$0008,$0050(a0)
		addq.b  #$01,$0030(a0)
		rts
