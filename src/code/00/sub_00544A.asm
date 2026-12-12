; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00544A: 00544A-005456 (confirmed: executed in the CDL runs)

sub_00544A:
		cmpa.w  #$B800,a0
		beq.w   sub_005620
		jmp     sub_00563E(pc)
