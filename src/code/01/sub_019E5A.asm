; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_019E5A: 019E5A-019E96 (confirmed: executed in the CDL runs)

sub_019E5A:
		move.w  #$0100,($00A11100).l
		lea     ($00C00004).l,a6
		move.l  #$93109403,(a6)
		move.w  #$9510,(a6)
		move.w  #$9683,(a6)
		move.w  #$977F,(a6)
		move.l  #$40000080,($FC00).w
		move.w  ($FC00).w,(a6)
		move.w  ($FC02).w,(a6)
		move.w  #$0000,($00A11100).l
		jmp     loc_019ECE(pc)
