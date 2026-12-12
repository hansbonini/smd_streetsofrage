; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00CD10: 00CD10-00CD22 (confirmed: executed in the CDL runs)

sub_00CD10:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_00CD20
		move.w  #$0004,$0054(a0)
		addq.w  #$0001,($E00E).w
loc_00CD20:
		rts
