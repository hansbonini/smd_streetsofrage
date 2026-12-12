; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01724C: 01724C-017262 (traced: reached by the static sweep)

sub_01724C:
		movea.l a0,a2
		exg.l   a0,a1
		movea.l d2,a1
		move.l  a1,$0004(a0)
		jsr     (sub_00B1A2).l
		exg.l   a0,a1
		movea.l a2,a0
		rts
