; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BBAA: 00BBAA-00BBE2 (traced: reached by the static sweep)

sub_00BBAA:
		ori.b   #$0A,$0001(a0)
		move.w  #$0090,$0018(a0)
		move.w  #$00C8,$0010(a0)
		lea     (SpriteMap_03ED66).l,a1
		move.w  #$E1BD,d1
		jsr     sub_00B1DA(pc)
		addq.b  #$01,$000A(a0)
		move.b  #$03,$0068(a0)
		move.b  $0068(a0),$0069(a0)
		move.w  #$00AC,($F4FA).w
		rts
