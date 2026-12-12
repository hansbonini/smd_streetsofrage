; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00F2CE: 00F2CE-00F2DE (confirmed: executed in the CDL runs)

sub_00F2CE:
		jsr     sub_0096EC(pc)
		beq.s   loc_00F2DC
		lea     data_00F2DE(pc),a1
		jmp     loc_00933C(pc)
loc_00F2DC:
		rts
