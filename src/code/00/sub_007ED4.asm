; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007ED4: 007ED4-007EEA (confirmed: executed in the CDL runs)

sub_007ED4:
		lea     ($D980).w,a6
		moveq.l #$11,d7
loc_007EDA:
		tst.b   $0000(a6)
		beq.s   loc_007EE8
		lea     -$0080(a6),a6
		dbf     d7,loc_007EDA
loc_007EE8:
		rts
