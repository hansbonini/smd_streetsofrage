; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01884A: 01884A-01885A (traced: reached by the static sweep)

sub_01884A:
		lea     ($FC4D).w,a6
		move.l  #$4BAA0003,($00C00004).l
		bra.s   loc_018898
