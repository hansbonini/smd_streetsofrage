; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D150: 00D150-00D162 (confirmed: executed in the CDL runs)

sub_00D150:
		subq.w  #$0001,$0066(a0)
		bne.s   loc_00D15A
		jmp     sub_012B02(pc)
loc_00D15A:
		lea     jtbl_00D162(pc),a1
		jmp     sub_012B3C(pc)
