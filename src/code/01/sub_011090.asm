; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011090: 011090-0110A8 (confirmed: executed in the CDL runs)

sub_011090:
		move.l  data_0110A8(pc),(a2)
		move.l  data_0110A8(pc),(a2)
		move.l  data_0110A8(pc),(a2)
		move.l  d1,(a2)
		move.l  d1,(a2)
		move.l  d1,(a2)
		move.l  d1,(a2)
		move.l  d1,(a2)
		rts
