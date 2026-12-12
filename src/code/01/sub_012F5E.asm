; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012F5E: 012F5E-012F78 (traced: reached by the static sweep)

sub_012F5E:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_012F76
		move.w  #$001E,$0054(a0)
		andi.b  #$FB,$0001(a0)
		move.b  #$03,$0030(a0)
loc_012F76:
		rts
