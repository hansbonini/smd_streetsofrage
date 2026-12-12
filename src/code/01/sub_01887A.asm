; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01887A: 01887A-01888A (traced: reached by the static sweep)

sub_01887A:
		lea     ($FC41).w,a6
		move.l  #$472A0003,($00C00004).l
		bra.s   loc_018898
