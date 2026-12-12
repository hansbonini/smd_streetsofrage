; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012C26: 012C26-012C3E (traced: reached by the static sweep)

sub_012C26:
		bset.b  #$01,($FA78).w
		jsr     sub_012D9E(pc)
		move.b  #$03,$005A(a0)
		move.b  #$0E,$0030(a0)
		rts
