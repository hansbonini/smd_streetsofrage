; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BB94: 00BB94-00BBA6 (confirmed: executed in the CDL runs)

sub_00BB94:
		subq.w  #$0001,$0066(a0)
		bne.s   loc_00BB9E
		jmp     sub_012B02(pc)
loc_00BB9E:
		lea     jtbl_00BBA6(pc),a1
		jmp     sub_012B3C(pc)
