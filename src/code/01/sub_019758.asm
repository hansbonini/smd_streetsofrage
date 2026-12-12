; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_019758: 019758-0197D8 (confirmed: executed in the CDL runs)

sub_019758:
		move.w  #$0100,($00A11100).l
		lea     ($00C00004).l,a6
		move.w  #$8F04,(a6)
		move.l  #$93009401,(a6)
		move.w  #$9500,(a6)
		move.w  #$96AD,(a6)
		move.w  #$977F,(a6)
		move.l  #$74000083,($FC00).w
		move.w  ($FC00).w,(a6)
		move.w  ($FC02).w,(a6)
		move.w  #$8F02,(a6)
		move.w  #$0000,($00A11100).l
		move.w  #$0100,($00A11100).l
		lea     ($00C00004).l,a6
		move.w  #$8F04,(a6)
		move.l  #$93009401,(a6)
		move.w  #$9500,(a6)
		move.w  #$96AC,(a6)
		move.w  #$977F,(a6)
		move.l  #$74020083,($FC00).w
		move.w  ($FC00).w,(a6)
		move.w  ($FC02).w,(a6)
		move.w  #$8F02,(a6)
		move.w  #$0000,($00A11100).l
