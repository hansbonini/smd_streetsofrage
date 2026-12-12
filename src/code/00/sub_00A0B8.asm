; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00A0B8: 00A0B8-00A0C2 (confirmed: executed in the CDL runs)

sub_00A0B8:
		moveq.l #$10,d0
		moveq.l #$02,d2
		moveq.l #$E0,d3
		bsr.s   sub_00A0C2
		bra.s   loc_00A11A
