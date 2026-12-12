; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006D56: 006D56-006D72 (confirmed: executed in the CDL runs)

sub_006D56:
		move.w  #$0050,$0018(a0)
		move.w  $0018(a0),$0060(a0)
		move.b  #$14,$0047(a0)
		lea     (SpriteMap_06D2A6).l,a1
		jmp     sub_006ABC(pc)
