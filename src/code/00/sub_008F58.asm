; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_008F58: 008F58-008F7C (confirmed: executed in the CDL runs)

sub_008F58:
		bsr.s   sub_008F98
		beq.s   loc_008F6E
		tst.b   ($FC06).w
		bne.s   loc_008F96
		move.b  ($FC05).w,d0
		or.b    ($FC09).w,d0
		bmi.s   loc_008F82
		rts
loc_008F6E:
		move.w  #$0040,($FB06).w
		move.w  #$0002,($FB0A).w
		rts
