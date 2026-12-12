; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_010CE6: 010CE6-010CF4 (confirmed: executed in the CDL runs)

sub_010CE6:
		add.w   d0,d0
		add.w   d6,d0
		move.w  d0,(a1)+
		addq.w  #$0001,d0
		move.w  d0,$004E(a1)
loc_010CF2:
		rts
