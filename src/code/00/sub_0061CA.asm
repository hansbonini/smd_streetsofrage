; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0061CA: 0061CA-0061E0 (confirmed: executed in the CDL runs)

sub_0061CA:
		jsr     sub_006AA6(pc)
		ori.b   #$40,$0001(a0)
		movea.l #SpriteMap_06FD42,a1
		moveq.l #$00,d1
		jmp     sub_00B1DE(pc)
