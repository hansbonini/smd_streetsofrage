; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_019FDA: 019FDA-01A01E (confirmed: executed in the CDL runs)

sub_019FDA:
		jsr     sub_019DA6(pc)
		jsr     (sub_001802).l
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
		bra.s   loc_01A06E
