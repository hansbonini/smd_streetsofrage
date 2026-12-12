; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_008320: 008320-00832A (confirmed: executed in the CDL runs)

sub_008320:
		move.w  a2,(a1)+
		addq.w  #$0001,a2
		dbf     d2,sub_008320
		bra.s   loc_0082F6
