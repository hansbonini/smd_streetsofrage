; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BD42: 00BD42-00BD5E (traced: reached by the static sweep)

sub_00BD42:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_00BD5C
		move.w  #$00C8,$0054(a0)
		move.b  #$02,$0030(a0)
		jsr     sub_00BE2E(pc)
		jmp     loc_00BE44(pc)
loc_00BD5C:
		rts
