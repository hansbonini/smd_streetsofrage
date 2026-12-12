; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BC72: 00BC72-00BCA2 (traced: reached by the static sweep)

sub_00BC72:
		ori.b   #$0A,$0001(a0)
		move.w  #$0044,$0018(a0)
		move.w  #$009E,$0010(a0)
		move.l  #$FFFFF900,$001C(a0)
		lea     (SpriteMap_03ED66).l,a1
		move.w  #$61BD,d1
		jsr     (sub_00B1D6).l
		addq.b  #$01,$000A(a0)
		rts
