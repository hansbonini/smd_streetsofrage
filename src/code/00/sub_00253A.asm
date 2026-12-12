; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00253A: 00253A-002548 (confirmed: executed in the CDL runs)

sub_00253A:
		move.b  #$05,$004E(a0)
		move.w  #$0088,d0
		jmp     sub_002EE8(pc)
