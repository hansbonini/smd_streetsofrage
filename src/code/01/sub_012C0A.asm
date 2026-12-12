; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012C0A: 012C0A-012C26 (traced: reached by the static sweep)

sub_012C0A:
		bclr.b  #$00,($FA78).w
		beq.s   loc_012C24
		move.b  #$02,$005A(a0)
		move.w  #$003C,$0054(a0)
		move.b  #$0C,$0030(a0)
loc_012C24:
		rts
