; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018AF8: 018AF8-018B3C (confirmed: executed in the CDL runs)

sub_018AF8:
		lea     ($E000).w,a1
		jsr     sub_018C22(pc)
		lea     ($00FF0000).l,a2
		lea     ($EA00).w,a3
		lea     ($EC40).w,a4
		bsr.s   sub_018B3C
		lea     ($E100).w,a1
		jsr     sub_019332(pc)
		lea     ($00FF2000).l,a2
		lea     ($EB20).w,a3
		lea     ($ECE0).w,a4
		bsr.s   sub_018B3C
		moveq.l #$00,d0
		move.l  d0,($E00A).w
		move.l  d0,($E016).w
		move.l  d0,($E10A).w
		move.l  d0,($E116).w
		rts
