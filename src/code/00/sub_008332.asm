; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_008332: 008332-00833E (confirmed: executed in the CDL runs)

sub_008332:
		bsr.w   sub_008394
loc_008336:
		move.w  d1,(a1)+
		dbf     d2,loc_008336
		bra.s   loc_0082F6
