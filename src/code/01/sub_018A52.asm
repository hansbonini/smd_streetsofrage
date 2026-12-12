; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018A52: 018A52-018A6A (traced: reached by the static sweep)

sub_018A52:
		movea.l (a4)+,a1
		move.l  (a1)+,d0
		moveq.l #$16,d1
		moveq.l #$00,d2
		move.w  #$27C0,d3
		jsr     (sub_0080E4).l
		dbf     d6,sub_018A52
loc_018A68:
		rts
