; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0140CE: 0140CE-0140E4 (traced: reached by the static sweep)

sub_0140CE:
		move.w  d1,$000E(a0)
		movea.l $0004(a0),a1
		jmp     (sub_00B1A2).l
loc_0140DC:
		lea     jtbl_0140E4(pc),a1
		jmp     sub_012B3C(pc)
