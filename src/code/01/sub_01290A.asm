; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01290A: 01290A-012922 (confirmed: executed in the CDL runs)

sub_01290A:
		move.l  d7,($00C00004).l
loc_012910:
		moveq.l #$00,d0
		move.b  (a6)+,d0
		add.w   d5,d0
		move.w  d0,($00C00000).l
		dbf     d6,loc_012910
		rts
