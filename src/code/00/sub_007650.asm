; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007650: 007650-007662 (traced: reached by the static sweep)

sub_007650:
		lea     (SpriteMap_06ED4A).l,a1
		jsr     sub_006ABC(pc)
		move.b  $000B(a0),$000A(a0)
		rts
