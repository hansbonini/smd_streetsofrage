; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006416: 006416-006448 (confirmed: executed in the CDL runs)

sub_006416:
		move.b  #$02,$0030(a0)
		tst.b   $000B(a0)
		bne.s   loc_006432
		clr.b   $0030(a0)
		bset.b  #$00,$0001(a0)
		moveq.l #$AC,d7
		jsr     sub_005976(pc)
loc_006432:
		jsr     sub_006AA6(pc)
		move.w  #$0028,$0050(a0)
		movea.l #SpriteMap_01E2B2,a1
		moveq.l #$00,d1
		jmp     sub_00B1D6(pc)
