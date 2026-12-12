; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0128E2: 0128E2-01290A (confirmed: executed in the CDL runs)

sub_0128E2:
		moveq.l #$00,d0
		moveq.l #$00,d1
		move.b  (a6)+,d0
		move.b  d0,d1
		andi.b  #$F0,d0
		lsr.b   #$04,d0
		add.w   d5,d0
		move.w  d0,($00C00000).l
		andi.b  #$0F,d1
		add.w   d5,d1
		move.w  d1,($00C00000).l
		dbf     d6,sub_0128E2
		rts
