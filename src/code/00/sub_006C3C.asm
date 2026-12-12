; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006C3C: 006C3C-006C52 (confirmed: executed in the CDL runs)

sub_006C3C:
		jsr     sub_00B20E(pc)
		jsr     sub_00AD2A(pc)
		bne.w   sub_006C6E
		addi.l  #$0000F000,$0024(a0)
		rts
