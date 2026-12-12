; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01886A: 01886A-01887A (traced: reached by the static sweep)

sub_01886A:
		lea     ($FC45).w,a6
		move.l  #$482A0003,($00C00004).l
		bra.s   loc_018898
