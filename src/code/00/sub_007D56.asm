; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007D56: 007D56-007D78 (confirmed: executed in the CDL runs)

sub_007D56:
		ori.b   #$18,$0001(a0)
		move.w  #$03B0,$0010(a0)
		move.w  #$00F0,$0014(a0)
		move.w  #$0000,$0018(a0)
		lea     (SpriteMap_06E7EA).l,a1
		jmp     sub_006ABC(pc)
