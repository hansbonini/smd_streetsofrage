; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_019E96: 019E96-019F42 (confirmed: executed in the CDL runs)

sub_019E96:
		move.w  #$0100,($00A11100).l
		lea     ($00C00004).l,a6
		move.l  #$93409402,(a6)
		move.w  #$9500,(a6)
		move.w  #$9696,(a6)
		move.w  #$977F,(a6)
		move.l  #$46200080,($FC00).w
		move.w  ($FC00).w,(a6)
		move.w  ($FC02).w,(a6)
		move.w  #$0000,($00A11100).l
loc_019ECE:
		move.w  #$0100,($00A11100).l
		lea     ($00C00004).l,a6
		move.l  #$93009402,(a6)
		move.w  #$9500,(a6)
		move.w  #$96AF,(a6)
		move.w  #$977F,(a6)
		move.l  #$7C000082,($FC00).w
		move.w  ($FC00).w,(a6)
		move.w  ($FC02).w,(a6)
		move.w  #$0000,($00A11100).l
		move.w  #$0100,($00A11100).l
		lea     ($00C00004).l,a6
		move.l  #$93409401,(a6)
		move.w  #$9500,(a6)
		move.w  #$96ED,(a6)
		move.w  #$977F,(a6)
		move.l  #$78000082,($FC00).w
		move.w  ($FC00).w,(a6)
		move.w  ($FC02).w,(a6)
		move.w  #$0000,($00A11100).l
		bra.w   loc_01A06E
