; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006AD0: 006AD0-006AF4 (confirmed: executed in the CDL runs)

sub_006AD0:
		jsr     sub_00AA22(pc)
		beq.s   loc_006AF2
		tst.l   $001C(a0)
		beq.s   loc_006AE6
		bmi.s   loc_006AE2
		moveq.l #$02,d6
		bra.s   loc_006AF0
loc_006AE2:
		moveq.l #$00,d6
		bra.s   loc_006AF0
loc_006AE6:
		btst.b  #$01,$0009(a1)
		bne.s   loc_006AE2
		moveq.l #$02,d6
loc_006AF0:
		move.w  d7,d7
loc_006AF2:
		rts
