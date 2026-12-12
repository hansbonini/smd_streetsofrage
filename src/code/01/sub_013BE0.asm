; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013BE0: 013BE0-013BFC (traced: reached by the static sweep)

sub_013BE0:
		jsr     sub_01406E(pc)
		move.l  #$FFF80000,$0020(a0)
		move.l  #$00000000,$001C(a0)
		move.b  #$01,$005B(a0)
		rts
