; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_010E42: 010E42-010F30 (confirmed: executed in the CDL runs)

sub_010E42:
		tst.b   ($FF2A).w
		beq.s   loc_010E4A
		rts
loc_010E4A:
		lea     ($00C00000).l,a2
		lea     (Nem_06F3D4).l,a0
		lea     ($00FF8000).l,a4
		jsr     (sub_0081A4).l
		lea     ($00FF8060).l,a1
		move.w  ($FF02).w,d0
		lsl.w   #$06,d0
		lea     $00(a1,d0.w),a1
		movea.w a1,a5
		moveq.l #$3F,d7
loc_010E76:
		move.b  (a5),d0
		andi.b  #$F0,d0
		lsr.b   #$04,d0
		jsr     sub_010F6A(pc)
		lsl.b   #$04,d0
		move.b  d0,d1
		move.b  (a5),d0
		andi.b  #$0F,d0
		jsr     sub_010F6A(pc)
		or.b    d1,d0
		move.b  d0,(a5)+
		dbf     d7,loc_010E76
		move.l  #$5FC00003,($00C00004).l
		jsr     sub_0104B6(pc)
		lea     (Nem_01D0DA).l,a0
		lea     ($00FF8000).l,a4
		jsr     (sub_0081A4).l
		move.w  #$02B7,d7
		lea     ($00FF8000).l,a4
loc_010EC2:
		andi.l  #$11111111,(a4)+
		dbf     d7,loc_010EC2
		lea     ($00FF8000).l,a4
		lea     data_010F5C(pc),a3
		moveq.l #$0A,d7
		move.l  #$52400003,($00C00004).l
		bsr.s   sub_010F30
		cmpi.w  #$0007,($FF02).w
		bne.s   loc_010F24
		lea     data_010F60(pc),a3
		moveq.l #$00,d7
		moveq.l #$00,d6
		move.l  #$7E200003,($00C00004).l
		bsr.s   sub_010F32
		lea     data_010F5E(pc),a3
		moveq.l #$01,d7
		move.l  #$6F000002,($00C00004).l
		bsr.s   sub_010F30
		lea     data_010F5C(pc),a3
		moveq.l #$0A,d7
		move.l  #$5C000002,($00C00004).l
		bsr.s   sub_010F30
loc_010F24:
		moveq.l #$02,d7
		move.l  #$7E800003,($00C00004).l
