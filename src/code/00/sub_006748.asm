; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006748: 006748-00676C (confirmed: executed in the CDL runs)

sub_006748:
		move.w  #$0078,$0010(a0)
		move.w  #$0070,$0014(a0)
		move.w  #$0030,$0018(a0)
		ori.b   #$5E,$0001(a0)
		movea.l #SpriteMap_00676E,a1
		moveq.l #$00,d1
		jmp     sub_00B1D6(pc)
