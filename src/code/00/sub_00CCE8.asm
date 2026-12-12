; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00CCE8: 00CCE8-00CCFA (confirmed: executed in the CDL runs)

sub_00CCE8:
		subq.w  #$0001,$0066(a0)
		bne.s   loc_00CCF2
		jmp     sub_012B02(pc)
loc_00CCF2:
		lea     jtbl_00CCFA(pc),a1
		jmp     sub_012B3C(pc)
