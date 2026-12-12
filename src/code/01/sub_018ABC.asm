; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018ABC: 018ABC-018AC8 (confirmed: executed in the CDL runs)

sub_018ABC:
		lea     ($FF09).w,a2
		move.l  #$508A0003,d0
		bra.s   loc_018AD2
