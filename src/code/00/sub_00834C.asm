; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00834C: 00834C-00835A (confirmed: executed in the CDL runs)

sub_00834C:
		bsr.w   sub_008394
loc_008350:
		move.w  d1,(a1)+
		subq.w  #$0001,d1
		dbf     d2,loc_008350
		bra.s   loc_0082F6
