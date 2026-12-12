; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01888A: 01888A-0188A8 (traced: reached by the static sweep)

sub_01888A:
		lea     ($FC3D).w,a6
		move.l  #$462A0003,($00C00004).l
loc_018898:
		lea     ($00C00000).l,a1
		move.w  #$47DB,d6
		bsr.s   sub_0188A8
		bsr.s   sub_0188A8
		nop
