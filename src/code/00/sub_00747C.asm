; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00747C: 00747C-0074A6 (traced: reached by the static sweep)

sub_00747C:
		lea     (SpriteMap_06DBC8).l,a1
		jsr     sub_006ABC(pc)
		move.b  $000B(a0),d6
		beq.s   loc_007498
		move.b  d6,$0009(a0)
		move.b  #$02,$0030(a0)
		rts
loc_007498:
		ori.b   #$01,$003A(a0)
		move.w  #$00A0,$0018(a0)
		rts
