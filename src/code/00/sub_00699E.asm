; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00699E: 00699E-0069B6 (confirmed: executed in the CDL runs)

sub_00699E:
		lea     (SpriteMap_06F2B0).l,a1
		moveq.l #$00,d1
loc_0069A6:
		move.b  d1,$0050(a0)
		jsr     sub_006AA6(pc)
		jsr     sub_006ABC(pc)
		jmp     sub_0095E8(pc)
