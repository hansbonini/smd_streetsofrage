; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013E9E: 013E9E-013EBC (traced: reached by the static sweep)

sub_013E9E:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_013EBA
		jsr     sub_014072(pc)
		andi.b  #$FB,$0001(a0)
		move.w  #$000A,$0054(a0)
		move.b  #$03,$0030(a0)
loc_013EBA:
		rts
