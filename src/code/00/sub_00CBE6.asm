; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00CBE6: 00CBE6-00CBF8 (confirmed: executed in the CDL runs)

sub_00CBE6:
		subq.w  #$0001,$0066(a0)
		bne.s   loc_00CBF0
		jmp     sub_012B02(pc)
loc_00CBF0:
		lea     jtbl_00CBF8(pc),a1
		jmp     sub_012B3C(pc)
