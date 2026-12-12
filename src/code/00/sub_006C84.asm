; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006C84: 006C84-006C90 (confirmed: executed in the CDL runs)

sub_006C84:
		lea     jtbl_006C90(pc),a1
		jsr     sub_00B186(pc)
		jmp     loc_006A70(pc)
