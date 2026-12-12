; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BD5E: 00BD5E-00BD76 (traced: reached by the static sweep)

sub_00BD5E:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_00BD74
		move.w  #$00C8,$0054(a0)
		move.b  #$03,$0030(a0)
		jmp     sub_00BE2E(pc)
loc_00BD74:
		rts
