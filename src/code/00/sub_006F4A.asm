; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006F4A: 006F4A-006F5E (confirmed: executed in the CDL runs)

sub_006F4A:
		subq.w  #$0001,$0062(a0)
		bne.s   loc_006F5C
		move.w  ($E01E).w,d1
		addi.w  #$0140,d1
		jmp     loc_006EE6(pc)
loc_006F5C:
		rts
