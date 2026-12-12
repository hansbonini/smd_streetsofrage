; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D444: 00D444-00D456 (confirmed: executed in the CDL runs)

sub_00D444:
		subq.w  #$0001,$0066(a0)
		bne.s   loc_00D44E
		jmp     sub_012B02(pc)
loc_00D44E:
		lea     jtbl_00D456(pc),a1
		jmp     sub_012B3C(pc)
