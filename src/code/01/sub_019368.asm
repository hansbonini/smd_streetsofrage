; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_019368: 019368-01938A (confirmed: executed in the CDL runs)

sub_019368:
		move.l  $0002(a1),$0006(a1)
		move.w  ($E002).w,d0
		tst.w   ($FF02).w
		beq.s   loc_01937A
		asr.w   #$02,d0
loc_01937A:
		move.w  d0,$0002(a1)
		move.w  d0,$0050(a1)
		move.w  $0006(a1),$0052(a1)
		rts
