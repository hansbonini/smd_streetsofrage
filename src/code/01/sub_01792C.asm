; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01792C: 01792C-01793E (traced: reached by the static sweep)

sub_01792C:
		moveq.l #$04,d0
loc_01792E:
		swap    d0
		tst.b   $0060(a0)
		beq.s   loc_017938
		neg.l   d0
loc_017938:
		move.l  d0,$001C(a0)
		rts
