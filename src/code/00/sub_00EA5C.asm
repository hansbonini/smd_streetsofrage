; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00EA5C: 00EA5C-00EA8A (confirmed: executed in the CDL runs)

sub_00EA5C:
		move.b  #$12,$0030(a0)
		tst.w   $0032(a0)
		bmi.s   loc_00EA88
		btst.b  #$00,$0031(a0)
		bne.s   loc_00EA88
		btst.b  #$04,$0040(a0)
		beq.s   loc_00EA88
		btst.b  #$00,($FB09).w
		bne.w   sub_00991A
		move.w  #$1000,$0030(a0)
loc_00EA88:
		rts
