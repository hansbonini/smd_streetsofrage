; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00805A: 00805A-008064 (confirmed: executed in the CDL runs)

sub_00805A:
		moveq.l #$00,d1
		lea     ($F400).w,a1
		bsr.s   sub_008046
		bra.s   sub_008046
