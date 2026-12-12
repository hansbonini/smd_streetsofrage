; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D112: 00D112-00D124 (confirmed: executed in the CDL runs)

sub_00D112:
		subq.w  #$0001,$0066(a0)
		bne.s   loc_00D11C
		jmp     sub_012B02(pc)
loc_00D11C:
		lea     jtbl_00D124(pc),a1
		jmp     sub_012B3C(pc)
