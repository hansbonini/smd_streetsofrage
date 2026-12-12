; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_005218: 005218-005236 (confirmed: executed in the CDL runs)

sub_005218:
		tst.w   ($FA1A).w
		bne.s   loc_005234
		jsr     sub_00568A(pc)
		btst.b  #$07,$004B(a0)
		bne.w   sub_0056E6
		lea     jtbl_005236(pc),a1
		jmp     sub_00B186(pc)
loc_005234:
		rts
