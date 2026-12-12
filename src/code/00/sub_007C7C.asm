; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007C7C: 007C7C-007C94 (confirmed: executed in the CDL runs)

sub_007C7C:
		subi.w  #$001B,$0018(a0)
		ori.b   #$40,$0001(a0)
		lea     (SpriteMap_06E4A0).l,a1
		moveq.l #$00,d1
		jsr     sub_00B1DA(pc)
