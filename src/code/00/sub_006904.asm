; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006904: 006904-006914 (confirmed: executed in the CDL runs)

sub_006904:
		lea     jtbl_006914(pc),a1
		jsr     sub_00B186(pc)
		jsr     sub_0069CC(pc)
		jmp     loc_006A70(pc)
