; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00623A: 00623A-006256 (confirmed: executed in the CDL runs)

sub_00623A:
		jsr     sub_006AA6(pc)
		ori.b   #$40,$0001(a0)
		move.b  #$04,$0034(a0)
		movea.l #SpriteMap_06FB5A,a1
		moveq.l #$00,d1
		jmp     sub_00B1D6(pc)
