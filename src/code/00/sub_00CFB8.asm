; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00CFB8: 00CFB8-00CFCA (confirmed: executed in the CDL runs)

sub_00CFB8:
		subq.w  #$0001,$0066(a0)
		bne.s   loc_00CFC2
		jmp     sub_012B02(pc)
loc_00CFC2:
		lea     jtbl_00CFCA(pc),a1
		jmp     sub_012B3C(pc)
