; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007DFC: 007DFC-007E1E (confirmed: executed in the CDL runs)

sub_007DFC:
		ori.b   #$08,$0001(a0)
		move.w  #$0300,$0010(a0)
		move.w  #$0001,$0014(a0)
		move.w  #$00A0,$0018(a0)
		lea     (SpriteMap_06E84C).l,a1
		jmp     sub_006ABC(pc)
