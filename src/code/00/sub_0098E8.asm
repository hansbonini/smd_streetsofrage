; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0098E8: 0098E8-00991A (confirmed: executed in the CDL runs)

sub_0098E8:
		movea.w $0042(a0),a2
		move.l  $0010(a2),d0
		move.l  $0014(a2),d1
		move.l  $0010(a0),d4
		move.l  $0014(a0),d5
		sub.l   d4,d0
		bpl.s   loc_009902
		neg.l   d0
loc_009902:
		sub.l   d5,d1
		bpl.s   loc_009908
		neg.l   d1
loc_009908:
		cmp.l   d0,d1
		bpl.s   loc_00990E
		exg.l   d0,d1
loc_00990E:
		move.l  d0,d2
		add.l   d0,d0
		add.l   d2,d0
		lsr.l   #$03,d0
		add.l   d1,d0
		rts
