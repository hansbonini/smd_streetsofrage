; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_010690: 010690-01069E (confirmed: executed in the CDL runs)

sub_010690:
		move.b  (a1),d0
		addq.b  #$01,d0
		cmp.b   d7,d0
		bls.s   loc_01069A
		move.b  d6,d0
loc_01069A:
		move.b  d0,(a1)
		rts
