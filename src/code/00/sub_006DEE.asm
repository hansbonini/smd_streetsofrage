; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006DEE: 006DEE-006E06 (confirmed: executed in the CDL runs)

sub_006DEE:
		moveq.l #$00,d0
		move.b  $0049(a0),d0
		add.w   d0,d0
		move.w  data_006E06(pc,d0.w),$0018(a0)
		lea     (SpriteMap_06D2E6).l,a1
		jmp     sub_006ABC(pc)
