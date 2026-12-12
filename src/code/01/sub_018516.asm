; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018516: 018516-01852C (traced: reached by the static sweep)

sub_018516:
		moveq.l #$00,d0
		move.b  (a6)+,d0
		move.w  d0,d1
		lsr.w   #$04,d0
		add.w   d6,d0
		move.w  d0,(a4)+
		andi.b  #$0F,d1
		add.w   d6,d1
		move.w  d1,(a4)+
		rts
