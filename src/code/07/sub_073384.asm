; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_073384: 073384-0733A0 (confirmed: executed in the CDL runs)

sub_073384:
		tst.b   ($00FFF007).l
		beq.s   loc_073396
		move.b  #$80,($00FFF007).l
		rts
loc_073396:
		move.b  #$01,($00FFF007).l
		rts
