; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_010DA6: 010DA6-010DCA (confirmed: executed in the CDL runs)

sub_010DA6:
		add.w   d7,d7
		add.w   d7,d7
		lea     data_010DDE(pc,d7.w),a5
		move.w  #$0004,ccr
		abcd.b  -(a5),-(a6)
		abcd.b  -(a5),-(a6)
		abcd.b  -(a5),-(a6)
		bcc.s   loc_010DC8
		tst.b   -$0001(a5)
		bmi.s   loc_010DC8
		move.l  #$00999900,-$0001(a6)
loc_010DC8:
		rts
