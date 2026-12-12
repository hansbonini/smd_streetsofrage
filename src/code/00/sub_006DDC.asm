; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006DDC: 006DDC-006DEA (confirmed: executed in the CDL runs)

sub_006DDC:
		ori.b   #$80,$0001(a0)
		lea     jtbl_006DEA(pc),a1
		jmp     sub_00B186(pc)
