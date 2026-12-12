; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01559A: 01559A-0155B2 (traced: reached by the static sweep)

sub_01559A:
		moveq.l #$00,d0
		move.b  $007D(a1),d0
		move.b  data_0155B2(pc,d0.w),d0
		bmi.s   loc_0155B0
		move.b  d0,$0030(a0)
		move.b  #$00,$005B(a0)
loc_0155B0:
		rts
