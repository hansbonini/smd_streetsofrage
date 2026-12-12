; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013204: 013204-013218 (traced: reached by the static sweep)

sub_013204:
		move.w  #$000A,$0054(a0)
		andi.b  #$FB,$0001(a0)
		move.b  #$03,$0030(a0)
		rts
