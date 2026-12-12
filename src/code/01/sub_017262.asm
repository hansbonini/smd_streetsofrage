; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017262: 017262-017272 (traced: reached by the static sweep)

sub_017262:
		movea.w $006E(a0),a1
		tst.b   (a1)
		beq.s   loc_0171F6
		lea     jtbl_017272(pc),a1
		jmp     loc_015848(pc)
