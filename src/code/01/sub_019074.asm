; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_019074: 019074-0190AA (confirmed: executed in the CDL runs)

sub_019074:
		move.l  $000A(a1),d0
		move.l  $001E(a1),d1
		move.l  $001A(a1),d2
		move.l  $0002(a1),$0006(a1)
		add.l   d0,$0002(a1)
		cmp.l   $0002(a1),d1
		bge.s   loc_019098
		cmp.l   $0002(a1),d2
		bgt.s   loc_01909C
		move.l  d2,d1
loc_019098:
		move.l  d1,$0002(a1)
loc_01909C:
		andi.w  #$3FFF,$0002(a1)
		andi.w  #$3FFF,$0006(a1)
		rts
