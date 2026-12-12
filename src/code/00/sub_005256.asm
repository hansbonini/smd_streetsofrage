; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_005256: 005256-005278 (confirmed: executed in the CDL runs)

sub_005256:
		jsr     (sub_00B17E).l
		ori.b   #$41,$0001(a0)
		move.b  #$0F,$0000(a0)
		movea.l #SpriteMap_049AE0,a1
		moveq.l #$00,d1
		jsr     sub_00B1D6(pc)
		jmp     loc_005432(pc)
