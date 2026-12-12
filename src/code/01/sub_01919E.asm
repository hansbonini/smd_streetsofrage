; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01919E: 01919E-0191E0 (confirmed: executed in the CDL runs)

sub_01919E:
		lea     ($00FF5000).l,a2
		lea     ($00FF5A00).l,a3
		cmpa.w  #$E000,a1
		beq.s   loc_0191BC
		lea     ($00FF5400).l,a2
		lea     ($00FF5800).l,a3
loc_0191BC:
		tst.w   ($E00E).w
		beq.s   loc_0191C6
		adda.w  #$FFFA,a3
loc_0191C6:
		moveq.l #$1F,d7
loc_0191C8:
		move.w  (a2)+,d0
		move.w  d0,(a3)+
		move.w  d0,(a3)+
		move.w  d0,(a3)+
		move.w  d0,(a3)+
		move.w  d0,(a3)+
		move.w  d0,(a3)+
		move.w  d0,(a3)+
		move.w  d0,(a3)+
		dbf     d7,loc_0191C8
		rts
