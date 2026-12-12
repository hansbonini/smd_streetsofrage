; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006E2A: 006E2A-006E3E (confirmed: executed in the CDL runs)

sub_006E2A:
		tst.w   ($FA1A).w
		beq.s   loc_006E36
		move.b  #$03,$0030(a0)
loc_006E36:
		lea     jtbl_006E3E(pc),a1
		jmp     sub_00B186(pc)
