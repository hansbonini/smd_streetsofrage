; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_004D1E: 004D1E-004D30 (confirmed: executed in the CDL runs)

sub_004D1E:
		move.w  (a3)+,d7
		move.w  (a3)+,d1
loc_004D22:
		moveq.l #$00,d0
		move.b  (a3)+,d0
		add.w   d1,d0
		move.w  d0,(a2)+
		dbf     d7,loc_004D22
		rts
