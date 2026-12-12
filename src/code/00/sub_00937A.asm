; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00937A: 00937A-00938C (confirmed: executed in the CDL runs)

sub_00937A:
		jsr     sub_00A59C(pc)
		beq.s   loc_00938A
		bsr.s   sub_00938C
		jsr     sub_00B1D6(pc)
		jmp     sub_0096EC(pc)
loc_00938A:
		rts
