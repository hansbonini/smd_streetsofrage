; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012DDA: 012DDA-012DF4 (traced: reached by the static sweep)

sub_012DDA:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_012DF2
		bclr.b  #$00,($FA78).w
		move.b  #$08,$005A(a0)
		move.b  #$10,$0030(a0)
loc_012DF2:
		rts
