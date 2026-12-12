; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01865C: 01865C-018670 (traced: reached by the static sweep)

sub_01865C:
		lea     data_0185F0(pc),a1
		jsr     sub_01852C(pc)
		lea     ($FC4D).w,a6
		move.w  #$47DB,d6
		jmp     loc_01850C(pc)
