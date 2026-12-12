; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0104D8: 0104D8-010502 (confirmed: executed in the CDL runs)

sub_0104D8:
		move.l  d1,-(a7)
		move.l  ($FF40).w,d1
		bne.s   loc_0104E6
		move.l  #$2A6D365A,d1
loc_0104E6:
		move.l  d1,d0
		asl.l   #$02,d1
		add.l   d0,d1
		asl.l   #$03,d1
		add.l   d0,d1
		move.w  d1,d0
		swap    d1
		add.w   d1,d0
		move.w  d0,d1
		swap    d1
		move.l  d1,($FF40).w
		move.l  (a7)+,d1
		rts
