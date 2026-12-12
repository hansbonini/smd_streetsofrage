; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_008394: 008394-008424 (confirmed: executed in the CDL runs)

sub_008394:
		move.w  a3,d3
		move.b  d4,d1
		add.b   d1,d1
		bcc.s   loc_0083A6
		subq.w  #$0001,d6
		btst.l  d6,d5
		beq.s   loc_0083A6
		ori.w   #$8000,d3
loc_0083A6:
		add.b   d1,d1
		bcc.s   loc_0083B4
		subq.w  #$0001,d6
		btst.l  d6,d5
		beq.s   loc_0083B4
		addi.w  #$4000,d3
loc_0083B4:
		add.b   d1,d1
		bcc.s   loc_0083C2
		subq.w  #$0001,d6
		btst.l  d6,d5
		beq.s   loc_0083C2
		addi.w  #$2000,d3
loc_0083C2:
		add.b   d1,d1
		bcc.s   loc_0083D0
		subq.w  #$0001,d6
		btst.l  d6,d5
		beq.s   loc_0083D0
		ori.w   #$1000,d3
loc_0083D0:
		add.b   d1,d1
		bcc.s   loc_0083DE
		subq.w  #$0001,d6
		btst.l  d6,d5
		beq.s   loc_0083DE
		ori.w   #$0800,d3
loc_0083DE:
		move.w  d5,d1
		move.w  d6,d7
		sub.w   a5,d7
		bcc.s   loc_00840E
		move.w  d7,d6
		addi.w  #$0010,d6
		neg.w   d7
		lsl.w   d7,d1
		move.b  (a0),d5
		rol.b   d7,d5
		add.w   d7,d7
		and.w   loc_008422(pc,d7.w),d5
		add.w   d5,d1
loc_0083FC:
		move.w  a5,d0
		add.w   d0,d0
		and.w   loc_008422(pc,d0.w),d1
		add.w   d3,d1
		move.b  (a0)+,d5
		lsl.w   #$08,d5
		move.b  (a0)+,d5
		rts
loc_00840E:
		beq.s   loc_008420
		lsr.w   d7,d1
		move.w  a5,d0
		add.w   d0,d0
		and.w   loc_008422(pc,d0.w),d1
		add.w   d3,d1
		move.w  a5,d0
		bra.s   sub_008444
loc_008420:
		moveq.l #$10,d6
loc_008422:
		bra.s   loc_0083FC
