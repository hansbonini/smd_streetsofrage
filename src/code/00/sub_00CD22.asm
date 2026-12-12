; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00CD22: 00CD22-00CD34 (confirmed: executed in the CDL runs)

sub_00CD22:
		subq.w  #$0001,$0066(a0)
		bne.s   loc_00CD2C
		jmp     sub_012B02(pc)
loc_00CD2C:
		lea     jtbl_00CD34(pc),a1
		jmp     sub_012B3C(pc)
