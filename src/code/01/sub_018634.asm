; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018634: 018634-018648 (traced: reached by the static sweep)

sub_018634:
		lea     data_01859C(pc),a1
		jsr     sub_01852C(pc)
		lea     ($FC45).w,a6
		move.w  #$47DB,d6
		jmp     loc_01850C(pc)
