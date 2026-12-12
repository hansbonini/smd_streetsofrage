; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00B228: 00B228-00B238 (confirmed: executed in the CDL runs)

sub_00B228:
		moveq.l #$00,d7
		move.l  d7,$001C(a0)
		move.l  d7,$0020(a0)
		move.l  d7,$0024(a0)
loc_00B236:
		rts
