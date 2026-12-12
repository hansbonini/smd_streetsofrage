; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018648: 018648-01865C (traced: reached by the static sweep)

sub_018648:
		lea     data_0185D4(pc),a1
		jsr     sub_01852C(pc)
		lea     ($FC49).w,a6
		move.w  #$47DB,d6
		jmp     loc_01850C(pc)
