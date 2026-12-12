; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_019E1E: 019E1E-019E5A (confirmed: executed in the CDL runs)

sub_019E1E:
		move.w  #$0100,($00A11100).l
		lea     ($00C00004).l,a6
		move.l  #$9300940B,(a6)
		move.w  #$9500,(a6)
		move.w  #$968B,(a6)
		move.w  #$977F,(a6)
		move.l  #$73400081,($FC00).w
		move.w  ($FC00).w,(a6)
		move.w  ($FC02).w,(a6)
		move.w  #$0000,($00A11100).l
		jmp     loc_019ECE(pc)
