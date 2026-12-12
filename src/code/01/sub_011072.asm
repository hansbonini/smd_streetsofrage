; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011072: 011072-01108E (confirmed: executed in the CDL runs)

sub_011072:
		clr.l   (a3)
		move.l  (a1),d1
		move.l  data_0110A8(pc),(a2)
		move.l  d1,(a2)
		move.l  d1,(a2)
		move.l  d1,(a2)
		move.l  d1,(a2)
		move.l  d1,(a2)
		move.l  data_0110A8(pc),(a2)
		move.l  data_0110A8(pc),(a2)
		rts
