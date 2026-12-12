; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_03F284: 03F284-03F29C (confirmed: executed in the CDL runs)

sub_03F284:
		lea     ($00C00004).l,a2
		move.w  #$8B03,(a2)
		move.w  #$855C,(a2)
		move.w  #$8D2F,(a2)
		move.w  #$9011,(a2)
		rts
