; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_07347E: 07347E-07348C (confirmed: executed in the CDL runs)

sub_07347E:
		moveq.l #$00,d0
		moveq.l #$00,d1
		move.b  (a4)+,d0
		move.b  (a4)+,d1
		lsl.w   #$08,d1
		or.w    d0,d1
		rts
