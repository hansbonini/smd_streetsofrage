; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D206: 00D206-00D210 (confirmed: executed in the CDL runs)

sub_00D206:
		moveq.l #$01,d0
		moveq.l #$01,d4
		moveq.l #$00,d5
		jmp     loc_00B838(pc)
