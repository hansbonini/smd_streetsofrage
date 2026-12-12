; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013F9A: 013F9A-013FB4 (traced: reached by the static sweep)

sub_013F9A:
		moveq.l #$00,d0
		move.b  $0034(a1),d0
		sub.w   d0,$0032(a0)
		bgt.s   loc_013FB2
		move.b  #$00,$005B(a0)
		move.b  #$0E,$0030(a0)
loc_013FB2:
		rts
