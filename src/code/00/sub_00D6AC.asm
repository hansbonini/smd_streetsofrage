; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D6AC: 00D6AC-00D6BC (confirmed: executed in the CDL runs)

sub_00D6AC:
		jsr     sub_0096EC(pc)
		beq.s   loc_00D6BA
		lea     data_00D6BC(pc),a1
		jmp     loc_00933C(pc)
loc_00D6BA:
		rts
