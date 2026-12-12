; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BE10: 00BE10-00BE22 (traced: reached by the static sweep)

sub_00BE10:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_00BE20
		move.b  #$09,$0030(a0)
		jmp     loc_00BE74(pc)
loc_00BE20:
		rts
