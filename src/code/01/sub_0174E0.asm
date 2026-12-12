; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0174E0: 0174E0-0174F4 (traced: reached by the static sweep)

sub_0174E0:
		jsr     sub_016AEC(pc)
		jsr     sub_016A1A(pc)
		clr.b   $0034(a0)
		lea     jtbl_0174F4(pc),a1
		jmp     loc_015848(pc)
