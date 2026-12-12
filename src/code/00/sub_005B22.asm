; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_005B22: 005B22-005B40 (confirmed: executed in the CDL runs)

sub_005B22:
		jsr     sub_00B20E(pc)
		move.w  $0060(a0),d0
		cmp.w   $0018(a0),d0
		bcs.s   loc_005B3E
		addq.b  #$01,$0030(a0)
		move.w  #$000C,$0052(a0)
		clr.w   ($FA44).w
loc_005B3E:
		rts
