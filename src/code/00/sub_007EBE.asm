; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007EBE: 007EBE-007ED4 (confirmed: executed in the CDL runs)

sub_007EBE:
		lea     ($D100).w,a6
		moveq.l #$11,d7
loc_007EC4:
		tst.b   $0000(a6)
		beq.s   loc_007ED2
		lea     $0080(a6),a6
		dbf     d7,loc_007EC4
loc_007ED2:
		rts
