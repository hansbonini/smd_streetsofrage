; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007F00: 007F00-007F18 (confirmed: executed in the CDL runs)

sub_007F00:
		bsr.s   sub_007F18
		bsr.s   sub_007F24
		bsr.s   sub_007F30
		move.l  #$70000003,($00C00004).l
		move.l  d1,(a1)
		move.l  d1,($DA00).w
		rts
