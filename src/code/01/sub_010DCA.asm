; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_010DCA: 010DCA-010DDA (confirmed: executed in the CDL runs)

sub_010DCA:
		add.w   d7,d7
		add.w   d7,d7
		lea     data_010DDE(pc,d7.w),a5
		move.w  #$0004,ccr
		abcd.b  -(a5),-(a6)
		rts
