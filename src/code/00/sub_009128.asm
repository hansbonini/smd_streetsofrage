; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009128: 009128-009152 (confirmed: executed in the CDL runs)

sub_009128:
		move.w  ($FF48).w,($00C00004).l
		move.w  #$2500,sr
		jsr     sub_007FB8(pc)
		jsr     (sub_01260E).l
		jsr     sub_010526(pc)
		move.w  ($FF46).w,($00C00004).l
		move.w  #$2700,sr
		addq.w  #$0002,($FF00).w
