; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007E92: 007E92-007EA8 (confirmed: executed in the CDL runs)

sub_007E92:
		lea     ($D080).w,a6
		moveq.l #$2F,d7
loc_007E98:
		tst.b   $0000(a6)
		beq.s   loc_007EA6
		lea     -$0080(a6),a6
		dbf     d7,loc_007E98
loc_007EA6:
		rts
