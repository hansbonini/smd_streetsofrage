; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00826A: 00826A-008274 (confirmed: executed in the CDL runs)

sub_00826A:
		move.l  d4,(a4)+
		subq.w  #$0001,a5
		move.w  a5,d4
		bne.s   sub_00821E
		rts
