; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01885A: 01885A-01886A (traced: reached by the static sweep)

sub_01885A:
		lea     ($FC49).w,a6
		move.l  #$4AAA0003,($00C00004).l
		bra.s   loc_018898
