; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012D9E: 012D9E-012DB4 (traced: reached by the static sweep)

sub_012D9E:
		move.w  #$005A,$0054(a0)
		btst.b  #$07,($FF44).w
		beq.s   loc_012DB2
		move.w  #$00B4,$0054(a0)
loc_012DB2:
		rts
