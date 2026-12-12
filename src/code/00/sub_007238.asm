; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007238: 007238-007250 (confirmed: executed in the CDL runs)

sub_007238:
		move.w  #$00A0,$0018(a0)
		move.b  $0040(a0),d0
		add.b   d0,$0030(a0)
		lea     (SpriteMap_06D5D2).l,a1
		jmp     sub_006ABC(pc)
