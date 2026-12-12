; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_003832: 003832-003842 (confirmed: executed in the CDL runs)

sub_003832:
		moveq.l #$00,d0
		move.b  $0050(a0),d0
		lsl.w   #$02,d0
		move.l  data_003842(pc,d0.w),$0024(a0)
		rts
