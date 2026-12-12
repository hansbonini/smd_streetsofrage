; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011708: 011708-01171C (confirmed: executed in the CDL runs)

sub_011708:
		move.w  (a3)+,d7
		move.w  (a3)+,d1
loc_01170C:
		moveq.l #$00,d0
		move.b  (a3)+,d0
		bmi.s   loc_01171A
		add.w   d1,d0
		move.w  d0,(a2)+
		dbf     d7,loc_01170C
loc_01171A:
		rts
