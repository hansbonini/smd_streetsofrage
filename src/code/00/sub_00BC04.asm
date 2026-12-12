; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BC04: 00BC04-00BC2E (traced: reached by the static sweep)

sub_00BC04:
		ori.b   #$0A,$0001(a0)
		move.w  #$004C,$0018(a0)
		move.w  #$008C,$0010(a0)
		move.l  #$FFFFE800,$001C(a0)
		lea     (SpriteMap_03ED66).l,a1
		move.w  #$61BD,d1
		jmp     (sub_00B1D6).l
