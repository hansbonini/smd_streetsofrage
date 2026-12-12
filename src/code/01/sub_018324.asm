; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018324: 018324-018334 (traced: reached by the static sweep)

sub_018324:
		subq.w  #$0001,d6
loc_018326:
		move.w  d0,d7
		movea.w a4,a6
		jsr     sub_010DA6(pc)
		dbf     d6,loc_018326
		rts
