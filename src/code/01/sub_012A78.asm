; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012A78: 012A78-012AAE (traced: reached by the static sweep)

sub_012A78:
		moveq.l #$00,d7
		move.w  d0,d1
		swap    d0
		movea.w $005C(a0),a1
		move.w  $0014(a1),d2
		sub.w   $0014(a0),d2
		bpl.s   loc_012A8E
		neg.w   d2
loc_012A8E:
		cmp.w   d0,d2
		bmi.s   loc_012A94
		moveq.l #$01,d7
loc_012A94:
		move.w  d2,d0
		swap    d0
		move.w  $0010(a1),d2
		sub.w   $0010(a0),d2
		bpl.s   loc_012AA4
		neg.w   d2
loc_012AA4:
		cmp.w   d1,d2
		bmi.s   loc_012AAA
		addq.b  #$02,d7
loc_012AAA:
		move.w  d2,d0
		rts
