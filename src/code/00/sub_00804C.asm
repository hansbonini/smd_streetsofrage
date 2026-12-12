; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00804C: 00804C-00805A (confirmed: executed in the CDL runs)

sub_00804C:
		moveq.l #$00,d1
		lea     ($E000).w,a1
		bsr.s   sub_008046
		bsr.s   sub_008046
		bsr.s   sub_008046
		bra.s   sub_008046
