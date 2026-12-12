; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D5B0: 00D5B0-00D5C8 (confirmed: executed in the CDL runs)

sub_00D5B0:
		subq.w  #$0001,$0054(a0)
		beq.s   loc_00D5C4
		move.w  #$8000,d0
		moveq.l #$FF,d4
		move.w  #$FFFE,d5
		jmp     loc_00B838(pc)
loc_00D5C4:
		jmp     sub_012B02(pc)
