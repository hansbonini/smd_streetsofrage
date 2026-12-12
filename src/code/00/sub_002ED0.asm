; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002ED0: 002ED0-002EE8 (confirmed: executed in the CDL runs)

sub_002ED0:
		move.w  $007E(a0),d1
		beq.w   sub_002EF2
		movea.w d1,a1
		move.w  $0010(a0),d2
		cmp.w   $0010(a1),d2
		bcs.s   sub_002EF2
		addq.w  #$0001,d0
		bra.s   sub_002EF2
