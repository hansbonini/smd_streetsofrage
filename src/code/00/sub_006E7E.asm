; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006E7E: 006E7E-006E94 (confirmed: executed in the CDL runs)

sub_006E7E:
		cmpi.w  #$0060,$0028(a0)
		bcs.w   sub_006C6E
		addi.l  #$FFFFE800,$0024(a0)
		jmp     sub_00B20E(pc)
