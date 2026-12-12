; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C8FE: 00C8FE-00C922 (confirmed: executed in the CDL runs)

sub_00C8FE:
		ori.b   #$0A,$0001(a0)
		move.w  #$0048,$0018(a0)
		move.w  #$00AC,$0010(a0)
		lea     (SpriteMap_03A300).l,a1
		move.w  #$04D9,d1
		jsr     sub_00B1E2(pc)
		addq.b  #$03,$000A(a0)
