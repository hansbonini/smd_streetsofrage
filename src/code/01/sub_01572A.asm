; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01572A: 01572A-01573C (traced: reached by the static sweep)

sub_01572A:
		move.w  d1,$000E(a0)
		movea.l $0004(a0),a1
		jsr     (sub_00B1A2).l
		jmp     sub_0156E0(pc)
