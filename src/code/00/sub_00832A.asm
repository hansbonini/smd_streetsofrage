; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00832A: 00832A-008332 (confirmed: executed in the CDL runs)

sub_00832A:
		move.w  a4,(a1)+
		dbf     d2,sub_00832A
		bra.s   loc_0082F6
