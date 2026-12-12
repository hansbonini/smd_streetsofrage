; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012DF4: 012DF4-012E10 (traced: reached by the static sweep)

sub_012DF4:
		subq.w  #$0001,$0056(a0)
		bne.s   loc_012E0E
		movea.w $0050(a0),a1
		move.b  #$01,$0058(a1)
		move.w  #$002A,$0054(a0)
		addq.b  #$01,$0030(a0)
loc_012E0E:
		rts
