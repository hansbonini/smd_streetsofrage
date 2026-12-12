; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0181BC: 0181BC-0181EA (confirmed: executed in the CDL runs)

sub_0181BC:
		tst.b   ($FA5A).w
		beq.s   loc_0181E8
		lea     ($00C00004).l,a0
		move.w  #$0100,($00A11100).l
		move.l  ($FB6A).w,(a0)
		move.l  ($FB64).w,(a0)
		move.w  ($FB68).w,(a0)
		move.l  ($FB6E).w,(a0)
		move.w  #$0000,($00A11100).l
loc_0181E8:
		rts
