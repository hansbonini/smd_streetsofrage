; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0091D4: 0091D4-009214 (confirmed: executed in the CDL runs)

sub_0091D4:
		move.w  ($FF48).w,($00C00004).l
		move.w  #$2500,sr
		moveq.l #$00,d1
		move.w  #$01FA,d7
		lea     ($00FF0000).l,a1
loc_0091EC:
		jsr     sub_0103D0(pc)
		dbf     d7,loc_0091EC
		move.w  #$0002,($FF06).w
		jsr     sub_00B3C6(pc)
		moveq.l #$91,d7
		jsr     sub_01069E(pc)
		move.w  ($FF46).w,($00C00004).l
		move.w  #$2700,sr
		addq.w  #$0002,($FF00).w
