; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012D42: 012D42-012D84 (traced: reached by the static sweep)

sub_012D42:
		bclr.b  #$00,($FA78).w
		bne.s   loc_012D4C
		rts
loc_012D4C:
		andi.b  #$F0,($FA78).w
		cmpi.b  #$20,($FA78).w
		beq.s   loc_012D6C
		jsr     sub_012D9E(pc)
		move.b  #$17,$005A(a0)
		move.b  #$0E,$0030(a0)
		rts
loc_012D6C:
		jsr     sub_012D9E(pc)
		move.w  #$0004,$0056(a0)
		move.b  #$0A,$005A(a0)
		move.b  #$0E,$0030(a0)
		rts
