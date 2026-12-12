; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012C62: 012C62-012C74 (traced: reached by the static sweep)

sub_012C62:
		jsr     sub_012D9E(pc)
		move.b  #$07,$005A(a0)
		move.b  #$0E,$0030(a0)
		rts
