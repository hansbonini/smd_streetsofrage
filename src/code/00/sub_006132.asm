; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006132: 006132-00614E (confirmed: executed in the CDL runs)

sub_006132:
		jsr     sub_006AA6(pc)
		ori.b   #$40,$0001(a0)
		move.b  #$03,$0034(a0)
		movea.l #SpriteMap_06FC1A,a1
		moveq.l #$00,d1
		jmp     sub_00B1D6(pc)
