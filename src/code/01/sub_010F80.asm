; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_010F80: 010F80-011072 (confirmed: executed in the CDL runs)

sub_010F80:
		cmpi.w  #$0028,($FF00).w
		beq.s   loc_010FA4
		cmpi.w  #$002A,($FF00).w
		beq.s   loc_010FA4
		cmpi.w  #$0014,($FF00).w
		bcs.w   loc_011070
		cmpi.w  #$001C,($FF00).w
		bcc.w   loc_011070
loc_010FA4:
		moveq.l #$03,d0
		jsr     (sub_00A5F4).l
		bclr.b  #$00,($FA7A).w
		beq.s   loc_010FD0
		move.l  #$52400003,($00C00004).l
		moveq.l #$0A,d7
		moveq.l #$00,d1
		lea     ($00C00000).l,a1
loc_010FC8:
		jsr     sub_010412(pc)
		dbf     d7,loc_010FC8
loc_010FD0:
		tst.b   ($DE00).w
		bne.s   loc_010FDE
		move.w  #$9204,($00C00004).l
loc_010FDE:
		cmpi.w  #$0018,($FF00).w
		beq.s   loc_011018
		cmpi.w  #$001A,($FF00).w
		beq.s   loc_011018
		tst.b   ($FA77).w
		beq.s   loc_010FFC
		move.w  #$9205,($00C00004).l
loc_010FFC:
		tst.b   ($F500).w
		beq.s   loc_011018
		tst.b   ($DE00).w
		bne.s   loc_011010
		move.w  #$9205,($00C00004).l
loc_011010:
		moveq.l #$09,d0
		jsr     (sub_00A5F4).l
loc_011018:
		lea     ($00C00000).l,a2
		lea     ($FC0C).w,a3
		move.l  (a3),d0
		movea.l d0,a1
		beq.s   loc_011034
		move.l  #$5B400003,($00C00004).l
		bsr.s   sub_011072
loc_011034:
		addq.w  #$0004,a3
		move.l  (a3),d0
		movea.l d0,a1
		beq.s   loc_011048
		move.l  #$5B600003,($00C00004).l
		bra.s   sub_011072
loc_011048:
		lea     ($F502).w,a1
		tst.w   (a1)+
		beq.s   loc_01105C
		move.l  #$5F800003,($00C00004).l
		bsr.s   sub_01108E
loc_01105C:
		lea     ($F508).w,a1
		tst.w   (a1)+
		beq.s   loc_011070
		move.l  #$5FA00003,($00C00004).l
		bra.s   sub_01108E
loc_011070:
		rts
