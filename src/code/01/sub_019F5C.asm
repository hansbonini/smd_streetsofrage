; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_019F5C: 019F5C-019FDA (confirmed: executed in the CDL runs)

sub_019F5C:
		jsr     sub_019DA6(pc)
		move.l  ($F914).w,d0
		beq.s   loc_019F78
		clr.l   ($F914).w
		move.l  d0,($00C00004).l
		move.w  ($F918).w,($00C00000).l
loc_019F78:
		move.w  ($F926).w,d0
		beq.s   loc_019F9E
		clr.w   ($F926).w
		lea     ($F928).w,a1
		lea     ($00C00004).l,a3
		lea     ($00C00000).l,a2
		move.w  d0,(a3)
		move.w  #$0003,(a3)
		jsr     (sub_0104B2).l
loc_019F9E:
		move.w  #$0100,($00A11100).l
		lea     ($00C00004).l,a6
		move.l  #$93409401,(a6)
		move.w  #$9500,(a6)
		move.w  #$96ED,(a6)
		move.w  #$977F,(a6)
		move.l  #$70000083,($FC00).w
		move.w  ($FC00).w,(a6)
		move.w  ($FC02).w,(a6)
		move.w  #$0000,($00A11100).l
		bra.w   loc_01A06E
