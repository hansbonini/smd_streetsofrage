; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00211C: 00211C-00212C (confirmed: executed in the CDL runs)

sub_00211C:
		cmpi.b  #$02,$000A(a0)
		beq.s   loc_002128
		jsr     sub_0039E8(pc)
loc_002128:
		jmp     sub_00389A(pc)
