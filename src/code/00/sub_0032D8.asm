; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0032D8: 0032D8-0032F2 (confirmed: executed in the CDL runs)

sub_0032D8:
		moveq.l #$00,d0
		move.b  $0030(a0),d0
		lsr.w   #$01,d0
		move.b  data_0032F2(pc,d0.w),d0
		bmi.s   loc_0032EC
		move.b  d0,$007D(a0)
		rts
loc_0032EC:
		clr.b   $007D(a0)
		rts
