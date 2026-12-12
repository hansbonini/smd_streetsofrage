; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018620: 018620-018634 (traced: reached by the static sweep)

sub_018620:
		lea     data_018580(pc),a1
		jsr     sub_01852C(pc)
		lea     ($FC41).w,a6
		move.w  #$47DB,d6
		jmp     loc_01850C(pc)
