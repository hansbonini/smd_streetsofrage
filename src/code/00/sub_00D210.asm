; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D210: 00D210-00D224 (confirmed: executed in the CDL runs)

sub_00D210:
		subq.w  #$0001,$0066(a0)
		bne.s   loc_00D21C
		move.b  #$02,$0030(a0)
loc_00D21C:
		lea     jtbl_00D224(pc),a1
		jmp     sub_012B3C(pc)
