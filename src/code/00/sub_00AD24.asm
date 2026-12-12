; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00AD24: 00AD24-00AD2A (confirmed: executed in the CDL runs)

sub_00AD24:
		moveq.l #$00,d1
		moveq.l #$00,d2
		bra.s   sub_00AD30
