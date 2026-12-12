; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D438: 00D438-00D444 (confirmed: executed in the CDL runs)

sub_00D438:
		move.w  #$8002,d0
		moveq.l #$FF,d4
		moveq.l #$00,d5
		jmp     loc_00B838(pc)
