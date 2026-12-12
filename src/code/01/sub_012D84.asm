; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012D84: 012D84-012D9E (traced: reached by the static sweep)

sub_012D84:
		bclr.b  #$00,($FA78).w
		beq.s   loc_012D9C
		jsr     sub_012D9E(pc)
		move.b  #$0E,$0030(a0)
		move.b  #$04,$005A(a0)
loc_012D9C:
		rts
