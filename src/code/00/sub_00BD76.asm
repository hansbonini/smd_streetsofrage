; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BD76: 00BD76-00BD8E (traced: reached by the static sweep)

sub_00BD76:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_00BD8C
		move.w  #$0064,$0054(a0)
		move.b  #$04,$0030(a0)
		jmp     loc_00BE44(pc)
loc_00BD8C:
		rts
