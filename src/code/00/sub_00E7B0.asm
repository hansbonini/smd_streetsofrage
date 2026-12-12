; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00E7B0: 00E7B0-00E80A (confirmed: executed in the CDL runs)

sub_00E7B0:
		movea.w $0042(a0),a1
		move.b  $0030(a1),d0
		andi.b  #$FE,d0
		cmpi.b  #$5C,d0
		beq.s   loc_00E802
		jsr     sub_00A9BA(pc)
		beq.s   loc_00E7FE
		bmi.s   loc_00E7EE
		tst.w   $004C(a1)
		bne.s   loc_00E7F0
		move.w  $0018(a1),d0
		sub.w   $0018(a0),d0
		bpl.s   loc_00E7DC
		neg.w   d0
loc_00E7DC:
		cmpi.w  #$0008,d0
		bcc.s   loc_00E7F0
		move.b  #$02,$007D(a1)
		move.w  #$0C00,$0030(a0)
loc_00E7EE:
		rts
loc_00E7F0:
		move.b  d5,$007D(a1)
		move.w  $004C(a1),$007E(a1)
		clr.b   $007C(a1)
loc_00E7FE:
		moveq.l #$00,d0
		rts
loc_00E802:
		move.w  #$0D00,$0030(a0)
		rts
