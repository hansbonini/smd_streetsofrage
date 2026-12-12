; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002E6C: 002E6C-002E7A (confirmed: executed in the CDL runs)

sub_002E6C:
		cmpi.b  #$06,$0030(a0)
		bcs.s   loc_002E78
		moveq.l #$02,d0
		bra.s   sub_002EE8
loc_002E78:
		rts
