; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014E44: 014E44-014E5E (traced: reached by the static sweep)

sub_014E44:
		move.b  #$03,$000A(a0)
loc_014E4A:
		bclr.b  #$02,$0037(a0)
		move.b  #$00,$005B(a0)
		move.b  #$03,$0030(a0)
		rts
