; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_019DA6: 019DA6-019DC4 (confirmed: executed in the CDL runs)

sub_019DA6:
		move.l  #$74000003,($00C00004).l
		move.w  ($E002).w,d0
		neg.w   d0
		move.w  d0,(a1)
		move.w  ($E102).w,d0
		neg.w   d0
		move.w  d0,(a1)
		jmp     sub_0196A4(pc)
