; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_005C46: 005C46-005C66 (confirmed: executed in the CDL runs)

sub_005C46:
		jsr     sub_0095E8(pc)
		jsr     sub_006AA6(pc)
		ori.b   #$40,$0001(a0)
		move.b  #$05,$0034(a0)
		movea.l #SpriteMap_06FA06,a1
		moveq.l #$00,d1
		jmp     sub_00B1D6(pc)
