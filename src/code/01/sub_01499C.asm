; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01499C: 01499C-0149B0 (traced: reached by the static sweep)

sub_01499C:
		move.b  #$00,$007C(a1)
		move.b  #$00,$005B(a0)
		move.b  #$03,$0030(a0)
		rts
