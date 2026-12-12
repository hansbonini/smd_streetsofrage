; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_008274: 008274-008280 (confirmed: executed in the CDL runs)

sub_008274:
		eor.l   d4,d2
		move.l  d2,(a4)+
		subq.w  #$0001,a5
		move.w  a5,d4
		bne.s   sub_00821E
		rts
