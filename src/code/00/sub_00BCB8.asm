; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BCB8: 00BCB8-00BCF0 (traced: reached by the static sweep)

sub_00BCB8:
		ori.b   #$0A,$0001(a0)
		move.l  #$00840001,d0
		jsr     sub_012B0A(pc)
		move.b  #$01,$0037(a1)
		move.w  #$0064,$0018(a0)
		move.w  #$00BE,$0010(a0)
		move.l  #$00000400,$0024(a0)
		lea     (SpriteMap_03ED66).l,a1
		move.w  #$61BD,d1
		jmp     sub_00B1DA(pc)
