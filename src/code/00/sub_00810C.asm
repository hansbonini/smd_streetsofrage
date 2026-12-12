; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00810C: 00810C-00813C (confirmed: executed in the CDL runs)

sub_00810C:
		move.w  #$0100,($00A11100).l
		lea     ($00A10003).l,a1
		lea     ($FC04).w,a0
		lea     ($FF2C).w,a2
		bsr.s   sub_00813C
		lea     ($00A10005).l,a1
		addq.w  #$0002,a0
		lea     ($FF30).w,a2
		bsr.s   sub_00813C
		move.w  #$0000,($00A11100).l
		rts
