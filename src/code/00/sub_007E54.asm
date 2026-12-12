; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007E54: 007E54-007E86 (confirmed: executed in the CDL runs)

sub_007E54:
		moveq.l #$00,d0
		move.b  $0041(a0),d0
		beq.s   loc_007E84
		clr.b   $0041(a0)
		jsr     sub_007EEA(pc)
		beq.s   loc_007E6C
		jsr     sub_007E92(pc)
		bne.s   loc_007E84
loc_007E6C:
		move.w  $0010(a0),$0010(a6)
		move.w  $0014(a0),$0014(a6)
		move.w  $0018(a0),$0018(a6)
		move.b  loc_007E84+$1(pc,d0.w),$0000(a6)
loc_007E84:
		rts
