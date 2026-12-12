; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001A12: 001A12-001A20 (confirmed: executed in the CDL runs)

sub_001A12:
		jsr     sub_001BDC(pc)
		lea     jtbl_001A20(pc),a1
		jmp     (sub_00B186).l
