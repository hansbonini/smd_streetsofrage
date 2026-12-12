; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_07385E: 07385E-07388C (confirmed: executed in the CDL runs)

sub_07385E:
		move.b  (a4)+,d0
		bset.b  #$02,(a3)
		move.b  #$C0,$0001(a3)
		move.b  #$DF,($00C00011).l
		move.b  #$E7,($00C00011).l
		move.b  #$C0,($00C00011).l
		move.b  #$00,($00C00011).l
		rts
