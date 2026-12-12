; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012E98: 012E98-012EB6 (traced: reached by the static sweep)

sub_012E98:
		bclr.b  #$00,($FA78).w
		beq.s   loc_012EB4
		move.b  #$00,$000A(a0)
		andi.b  #$FB,$0001(a0)
		move.b  $005A(a0),$0030(a0)
		rts
loc_012EB4:
		rts
