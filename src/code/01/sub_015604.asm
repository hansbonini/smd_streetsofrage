; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_015604: 015604-015632 (traced: reached by the static sweep)

sub_015604:
		move.l  #$00003000,$005E(a0)
		move.l  #$FFF80000,$0024(a0)
		move.l  #$00038000,$001C(a0)
		movea.w $005C(a0),a1
		btst.b  #$01,$0009(a1)
		beq.s   loc_015630
		neg.l   $001C(a0)
		neg.l   $005E(a0)
loc_015630:
		rts
