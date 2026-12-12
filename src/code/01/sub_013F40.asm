; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013F40: 013F40-013F5E (traced: reached by the static sweep)

sub_013F40:
		moveq.l #$00,d0
		move.b  $007D(a1),d0
		move.b  data_013F5E(pc,d0.w),d0
		bmi.s   loc_013F5C
		move.b  d0,$0030(a0)
		move.b  #$00,$005B(a0)
		move.b  #$00,$0058(a0)
loc_013F5C:
		rts
