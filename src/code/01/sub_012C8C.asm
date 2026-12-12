; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012C8C: 012C8C-012CA4 (traced: reached by the static sweep)

sub_012C8C:
		jsr     sub_012D9E(pc)
		move.w  #$0004,$0056(a0)
		move.b  #$04,$005A(a0)
		move.b  #$0E,$0030(a0)
		rts
