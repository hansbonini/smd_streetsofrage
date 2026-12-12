; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007EEA: 007EEA-007F00 (confirmed: executed in the CDL runs)

sub_007EEA:
		lea     ($CD00).w,a6
		moveq.l #$07,d7
loc_007EF0:
		tst.b   $0000(a6)
		beq.s   loc_007EFE
		lea     $0080(a6),a6
		dbf     d7,loc_007EF0
loc_007EFE:
		rts
