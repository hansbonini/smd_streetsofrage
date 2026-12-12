; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006F7C: 006F7C-006F8C (confirmed: executed in the CDL runs)

sub_006F7C:
		tst.w   ($FA1A).w
		bne.w   loc_00706E
		lea     jtbl_006F8C(pc),a1
		jmp     sub_00B186(pc)
