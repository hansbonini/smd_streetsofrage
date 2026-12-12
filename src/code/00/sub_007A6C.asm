; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007A6C: 007A6C-007A7C (traced: reached by the static sweep)

sub_007A6C:
		tst.w   ($FA1A).w
		bne.s   loc_007A7A
		lea     jtbl_007A7C(pc),a1
		jmp     sub_00B186(pc)
loc_007A7A:
		rts
