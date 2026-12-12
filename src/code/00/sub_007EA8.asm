; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007EA8: 007EA8-007EBE (confirmed: executed in the CDL runs)

sub_007EA8:
		lea     ($C900).w,a6
		moveq.l #$07,d7
loc_007EAE:
		tst.b   $0000(a6)
		beq.s   loc_007EBC
		lea     $0080(a6),a6
		dbf     d7,loc_007EAE
loc_007EBC:
		rts
