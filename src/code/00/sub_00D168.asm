; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D168: 00D168-00D19E (confirmed: executed in the CDL runs)

sub_00D168:
		ori.b   #$01,$0001(a0)
		move.w  ($FF48).w,($00C00004).l
		move.w  #$2500,sr
		jsr     sub_00B7F8(pc)
		jsr     (sub_00805A).l
		move.b  #$01,($FA01).w
		move.w  ($FF46).w,($00C00004).l
		move.w  #$2700,sr
		move.b  #$01,$0030(a0)
		rts
