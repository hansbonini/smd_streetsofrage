; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012E68: 012E68-012E82 (traced: reached by the static sweep)

sub_012E68:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_012E80
		move.b  #$00,$000A(a0)
		andi.b  #$FB,$0001(a0)
		move.b  $005A(a0),$0030(a0)
loc_012E80:
		rts
