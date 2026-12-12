; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007E2C: 007E2C-007E42 (confirmed: executed in the CDL runs)

sub_007E2C:
		move.b  #$08,$0060(a0)
		ori.b   #$01,$0001(a0)
		lea     (SpriteMap_06E84C).l,a1
		jmp     sub_006ABC(pc)
