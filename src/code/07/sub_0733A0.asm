; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0733A0: 0733A0-0733C2 (confirmed: executed in the CDL runs)

sub_0733A0:
		move.b  (a4)+,$0025(a3)
		move.b  (a4)+,$0024(a3)
		move.b  (a4)+,$000F(a3)
		move.w  $0024(a3),d1
		tst.b   $000F(a3)
		beq.s   loc_0733BC
		add.w   d1,$0026(a3)
		rts
loc_0733BC:
		move.w  d1,$0026(a3)
		rts
