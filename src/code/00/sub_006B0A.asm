; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006B0A: 006B0A-006B34 (confirmed: executed in the CDL runs)

sub_006B0A:
		lea     (SpriteMap_06CCE8).l,a1
		jsr     sub_006ABC(pc)
		move.b  $0031(a0),d0
		beq.s   loc_006B26
		move.b  d0,$0009(a0)
		move.b  #$02,$0030(a0)
		rts
loc_006B26:
		ori.b   #$01,$003A(a0)
		move.w  #$00A0,$0018(a0)
		rts
