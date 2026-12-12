; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00707C: 00707C-00708A (confirmed: executed in the CDL runs)

sub_00707C:
		cmpi.w  #$00A0,$0018(a0)
		bcs.w   sub_00B20E
		jmp     sub_006C6E(pc)
