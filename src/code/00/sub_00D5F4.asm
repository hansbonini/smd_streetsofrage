; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D5F4: 00D5F4-00D606 (confirmed: executed in the CDL runs)

sub_00D5F4:
		subq.w  #$0001,$0054(a0)
		beq.s   loc_00D5FE
		jmp     loc_00B85A(pc)
loc_00D5FE:
		move.b  #$01,$0058(a0)
		rts
