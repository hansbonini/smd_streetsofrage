; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00352E: 00352E-00354E (confirmed: executed in the CDL runs)

sub_00352E:
		clr.b   $0056(a0)
		andi.b  #$FB,$004B(a0)
		neg.w   d7
		jsr     sub_004E6C(pc)
		tst.w   $0032(a0)
		bmi.s   loc_00354A
		beq.s   loc_00354A
		moveq.l #$00,d7
		rts
loc_00354A:
		moveq.l #$FF,d7
		rts
