; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0171F8: 0171F8-017206 (traced: reached by the static sweep)

sub_0171F8:
		moveq.l #$00,d1
		moveq.l #$0F,d7
loc_0171FC:
		move.l  d1,(a2)+
		move.l  d1,(a2)+
		dbf     d7,loc_0171FC
		rts
