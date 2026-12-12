; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D4A6: 00D4A6-00D4B2 (confirmed: executed in the CDL runs)

sub_00D4A6:
		move.w  #$8003,d0
		moveq.l #$FF,d4
		moveq.l #$00,d5
		jmp     loc_00B838(pc)
