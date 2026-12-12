; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BB18: 00BB18-00BB2A (confirmed: executed in the CDL runs)

sub_00BB18:
		subq.w  #$0001,$0066(a0)
		bne.s   loc_00BB22
		jmp     sub_012B02(pc)
loc_00BB22:
		lea     jtbl_00BB2A(pc),a1
		jmp     sub_012B3C(pc)
