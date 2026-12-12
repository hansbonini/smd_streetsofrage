; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00833E: 00833E-00834C (confirmed: executed in the CDL runs)

sub_00833E:
		bsr.w   sub_008394
loc_008342:
		move.w  d1,(a1)+
		addq.w  #$0001,d1
		dbf     d2,loc_008342
		bra.s   loc_0082F6
