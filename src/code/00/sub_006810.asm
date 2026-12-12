; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006810: 006810-006828 (confirmed: executed in the CDL runs)

sub_006810:
		subq.b  #$01,$000D(a0)
		bne.s   loc_006826
		addq.b  #$01,$0030(a0)
		bset.b  #$00,$0001(a0)
		move.b  #$06,$000D(a0)
loc_006826:
		rts
