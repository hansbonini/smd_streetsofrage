; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009152: 009152-009170 (confirmed: executed in the CDL runs)

sub_009152:
		tst.w   ($FB06).w
		beq.s   loc_009168
		tst.b   ($FC06).w
		bne.s   loc_00916E
		move.b  ($FC05).w,d0
		or.b    ($FC09).w,d0
		bpl.s   loc_00916E
loc_009168:
		move.w  #$0000,($FF00).w
loc_00916E:
		rts
