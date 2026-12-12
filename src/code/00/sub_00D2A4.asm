; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D2A4: 00D2A4-00D2BC (confirmed: executed in the CDL runs)

sub_00D2A4:
		move.b  #$01,($FA01).w
		subq.w  #$0001,$0066(a0)
		bne.s   loc_00D2B4
		jmp     sub_012B02(pc)
loc_00D2B4:
		lea     jtbl_00D2BC(pc),a1
		jmp     sub_012B3C(pc)
