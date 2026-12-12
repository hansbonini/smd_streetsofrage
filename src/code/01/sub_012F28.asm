; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012F28: 012F28-012F42 (traced: reached by the static sweep)

sub_012F28:
		move.l  #SpriteMap_03468A,$0004(a0)
		move.w  #$2130,d1
		moveq.l #$26,d0
		jsr     sub_0140CE(pc)
		move.b  #$01,$0030(a0)
		rts
