; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002550: 002550-00256C (confirmed: executed in the CDL runs)

sub_002550:
		jsr     sub_00351E(pc)
		bne.w   loc_0033E4
		moveq.l #$a2,d7
		jsr     sub_0035D6(pc)
		move.b  #$08,$0041(a0)
		move.w  #$008A,d0
		jmp     sub_002EE8(pc)
