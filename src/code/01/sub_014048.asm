; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014048: 014048-01406E (traced: reached by the static sweep)

sub_014048:
		move.w  $0008(a0),d1
		lsr.w   #$01,d1
		movea.w $005C(a0),a1
		move.l  $0010(a1),d0
		sub.l   $0010(a0),d0
		bmi.s   loc_014062
		bclr.l  #$00,d1
		bra.s   loc_014066
loc_014062:
		bset.l  #$00,d1
loc_014066:
		add.w   d1,d1
		move.w  d1,$0008(a0)
		rts
