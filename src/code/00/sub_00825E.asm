; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00825E: 00825E-00826A (confirmed: executed in the CDL runs)

sub_00825E:
		eor.l   d4,d2
		move.l  d2,(a4)
		subq.w  #$0001,a5
		move.w  a5,d4
		bne.s   sub_00821E
		rts
