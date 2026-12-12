; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017B42: 017B42-017B52 (traced: reached by the static sweep)

sub_017B42:
		moveq.l #$00,d0
		move.l  d0,$001C(a0)
		move.l  d0,$0020(a0)
		move.l  d0,$0024(a0)
		rts
