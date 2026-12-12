; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0061E0: 0061E0-0061F6 (confirmed: executed in the CDL runs)

sub_0061E0:
		addi.l  #$00008800,$0024(a0)
		jsr     sub_00B20E(pc)
		jsr     sub_00AD2A(pc)
		bne.w   sub_00B17E
		rts
