; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007CCE: 007CCE-007CEA (confirmed: executed in the CDL runs)

sub_007CCE:
		ori.b   #$10,$0001(a0)
		move.w  #$00A0,$0018(a0)
		lea     (SpriteMap_06DEBE).l,a1
		ori.b   #$01,$003A(a0)
		jmp     sub_006ABC(pc)
