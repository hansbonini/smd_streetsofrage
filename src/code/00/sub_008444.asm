; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_008444: 008444-008454 (confirmed: executed in the CDL runs)

sub_008444:
		sub.w   d0,d6
		cmpi.w  #$0009,d6
		bcc.s   loc_008452
		addq.w  #$0008,d6
		asl.w   #$08,d5
		move.b  (a0)+,d5
loc_008452:
		rts
