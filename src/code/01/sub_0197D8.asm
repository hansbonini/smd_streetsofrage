; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0197D8: 0197D8-019800 (confirmed: executed in the CDL runs)

sub_0197D8:
		move.w  #$0080,d2
		move.w  #$EFFF,d3
		moveq.l #$03,d4
		move.w  #$FF7F,d5
		lea     ($E000).w,a2
		lea     ($EA00).w,a3
		lea     ($EC40).w,a4
		bsr.s   sub_019800
		lea     ($E100).w,a2
		lea     ($EB20).w,a3
		lea     ($ECE0).w,a4
