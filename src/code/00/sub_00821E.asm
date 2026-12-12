; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00821E: 00821E-008254 (confirmed: executed in the CDL runs)

sub_00821E:
		moveq.l #$00,d4
		moveq.l #$08,d3
loc_008222:
		dbf     d0,loc_008214
		bra.s   sub_0081DC
loc_008228:
		subq.w  #$0006,d6
		cmpi.w  #$0009,d6
		bcc.s   loc_008236
		addq.w  #$0008,d6
		asl.w   #$08,d5
		move.b  (a0)+,d5
loc_008236:
		subq.w  #$0007,d6
		move.w  d5,d1
		lsr.w   d6,d1
		move.w  d1,d0
		andi.w  #$000F,d1
		andi.w  #$0070,d0
		cmpi.w  #$0009,d6
		bcc.s   loc_008212
		addq.w  #$0008,d6
		asl.w   #$08,d5
		move.b  (a0)+,d5
		bra.s   loc_008212
