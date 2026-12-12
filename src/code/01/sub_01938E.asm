; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01938E: 01938E-0193E4 (confirmed: executed in the CDL runs)

sub_01938E:
		tst.b   ($FA15).w
		beq.s   loc_0193B8
		move.w  $000E(a1),d0
		move.w  $0026(a1),d1
		eor.w   d0,d1
		bne.s   loc_0193B0
		clr.b   ($FA15).w
		clr.w   ($FB36).w
		move.b  #$01,($FA14).w
		bra.s   loc_0193B8
loc_0193B0:
		move.l  #$FFFF0000,$0016(a1)
loc_0193B8:
		move.l  $000E(a1),$0022(a1)
		jsr     sub_0192A4(pc)
		jsr     sub_019074(pc)
		jsr     sub_0194E4(pc)
		move.w  $0002(a1),$0050(a1)
		move.w  $0006(a1),$0052(a1)
		move.w  $000E(a1),$0054(a1)
		move.w  $0012(a1),$0056(a1)
		rts
