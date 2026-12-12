; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01860C: 01860C-018620 (traced: reached by the static sweep)

sub_01860C:
		lea     data_018564(pc),a1
		jsr     sub_01852C(pc)
		lea     ($FC3D).w,a6
		move.w  #$47DB,d6
		jmp     loc_01850C(pc)
