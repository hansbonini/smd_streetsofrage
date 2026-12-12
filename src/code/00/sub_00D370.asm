; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D370: 00D370-00D396 (confirmed: executed in the CDL runs)

sub_00D370:
		ori.b   #$0A,$0001(a0)
		move.w  #$0088,$0018(a0)
		move.w  #$0048,$0010(a0)
		lea     (SpriteMap_03A300).l,a1
		move.w  #$415D,d1
		jsr     (sub_00B1D6).l
		addq.b  #$01,$000A(a0)
