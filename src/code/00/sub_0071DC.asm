; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0071DC: 0071DC-0071EA (confirmed: executed in the CDL runs)

sub_0071DC:
		ori.b   #$80,$0001(a0)
		lea     jtbl_0071EA(pc),a1
		jmp     sub_00B186(pc)
