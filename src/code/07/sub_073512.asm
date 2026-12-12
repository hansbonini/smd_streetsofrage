; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_073512: 073512-073538 (confirmed: executed in the CDL runs)

sub_073512:
		move.b  #$B4,d0
		moveq.l #$00,d1
		move.b  $0014(a3),d3
		andi.b  #$3F,d3
		moveq.l #$00,d2
		move.b  (a4)+,d2
		lea     (SoundPan).l,a6
		move.b  $00(a6,d2.w),d1
		or.b    d3,d1
		move.b  d1,$0014(a3)
		bra.w   sub_07326E
