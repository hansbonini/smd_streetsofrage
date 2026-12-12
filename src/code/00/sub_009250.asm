; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009250: 009250-009278 (confirmed: executed in the CDL runs)

sub_009250:
		move.w  ($FF48).w,($00C00004).l
		move.w  #$2500,sr
		jsr     sub_007FB8(pc)
		jsr     sub_0087C6(pc)
		jsr     sub_010526(pc)
		move.w  ($FF46).w,($00C00004).l
		move.w  #$2700,sr
		addq.w  #$0002,($FF00).w
