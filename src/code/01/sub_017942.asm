; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017942: 017942-017954 (traced: reached by the static sweep)

sub_017942:
		moveq.l #$04,d0
		swap    d0
		tst.b   $0060(a0)
		bne.s   loc_01794E
		neg.l   d0
loc_01794E:
		move.l  d0,$001C(a0)
		rts
