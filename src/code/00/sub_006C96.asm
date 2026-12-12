; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006C96: 006C96-006CAC (confirmed: executed in the CDL runs)

sub_006C96:
		move.w  #$00A0,$0018(a0)
		ori.b   #$01,$003A(a0)
		lea     (SpriteMap_06D25E).l,a1
		jmp     sub_006ABC(pc)
