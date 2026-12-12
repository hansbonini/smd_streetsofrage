; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0158C4: 0158C4-0158D8 (traced: reached by the static sweep)

sub_0158C4:
		clr.b   $0034(a0)
		jsr     sub_016AEC(pc)
		jsr     sub_016A1A(pc)
		lea     jtbl_0158D8(pc),a1
		jmp     loc_015848(pc)
