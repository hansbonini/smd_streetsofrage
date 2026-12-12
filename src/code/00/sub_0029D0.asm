; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0029D0: 0029D0-002A10 (confirmed: executed in the CDL runs)

sub_0029D0:
		moveq.l #$02,d0
		btst.b  #$00,$0030(a0)
		bne.s   loc_0029DC
		neg.w   d0
loc_0029DC:
		add.w   d0,$001C(a0)
		clr.b   $0040(a0)
		move.l  #$FFFC0000,$0024(a0)
		andi.b  #$01,$0030(a0)
		addi.b  #$72,$0030(a0)
		jsr     sub_004D40(pc)
		moveq.l #$00,d7
		move.b  $0056(a0),d7
		clr.b   $0056(a0)
		jsr     sub_00352E(pc)
		bne.w   loc_0033E4
		rts
