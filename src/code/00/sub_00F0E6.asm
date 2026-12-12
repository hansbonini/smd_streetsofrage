; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00F0E6: 00F0E6-00F0F6 (confirmed: executed in the CDL runs)

sub_00F0E6:
		jsr     sub_0096EC(pc)
		beq.s   loc_00F0F4
		lea     data_00F0F6(pc),a1
		jmp     loc_00933C(pc)
loc_00F0F4:
		rts
