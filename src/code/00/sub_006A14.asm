; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006A14: 006A14-006A2A (confirmed: executed in the CDL runs)

sub_006A14:
		moveq.l #$BE,d7
		jsr     sub_005976(pc)
		lea     ($FF21).w,a6
		cmpa.w  #$B800,a0
		beq.s   loc_006A3A
		lea     ($FF24).w,a6
		bra.s   loc_006A3A
