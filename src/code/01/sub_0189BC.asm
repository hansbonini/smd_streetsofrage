; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0189BC: 0189BC-0189D6 (traced: reached by the static sweep)

sub_0189BC:
		moveq.l #$02,d7
		lea     ($B800).w,a0
		bsr.s   sub_0189D6
		lea     ($B880).w,a0
		bsr.s   sub_0189D6
		tst.b   d7
		bne.s   loc_018A00
		move.w  #$0056,($FB4C).w
		rts
