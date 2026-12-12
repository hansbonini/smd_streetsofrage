; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00AF46: 00AF46-00B0E8 (confirmed: executed in the CDL runs)

sub_00AF46:
		move.l  $0004(a0),d0
		beq.w   loc_00B0E6
		movea.l d0,a1
		move.w  $0008(a0),d0
		adda.w  $00(a1,d0.w),a1
		move.b  (a1)+,d1
		move.b  d1,($FA40).w
		move.b  (a1)+,d2
		move.w  $0010(a0),d2
		move.w  $0014(a0),d3
		asr.w   #$01,d3
		add.w   $0018(a0),d3
		addi.w  #$0080,d2
		addi.w  #$0080,d3
		btst.b  #$01,$0001(a0)
		bne.s   loc_00AF86
		sub.w   ($E002).w,d2
		sub.w   ($E00E).w,d3
loc_00AF86:
		move.w  #$FF80,d0
		cmpi.b  #$05,$0000(a0)
		beq.s   loc_00AFA4
		btst.b  #$03,$0001(a0)
		bne.s   loc_00AFC2
		tst.w   ($FA1A).w
		bne.s   loc_00AFC2
		move.w  #$FC80,d0
loc_00AFA4:
		cmpi.w  #$0500,d2
		bge.w   loc_00B17A
		cmp.w   d0,d2
		blt.w   loc_00B17A
		cmpi.w  #$0200,d3
		bcc.w   loc_00B17A
		cmpi.w  #$0010,d3
		bcs.w   loc_00B17A
loc_00AFC2:
		move.w  d2,$0028(a0)
		move.w  d3,$002C(a0)
		movea.w ($FB04).w,a2
		moveq.l #$00,d0
		moveq.l #$00,d1
		move.b  $000A(a0),d0
		add.w   d0,d0
		move.w  $00(a1,d0.w),d0
		subq.w  #$0002,d0
		bclr.l  #$0F,d0
		adda.w  d0,a1
		bne.s   loc_00B04A
		move.b  (a1)+,d1
		bmi.w   loc_00B0B6
		move.b  (a1)+,$0002(a0)
		move.b  (a1)+,$0003(a0)
		addq.w  #$0002,a1
		jsr     sub_00B118(pc)
loc_00AFFA:
		tst.b   ($FA03).w
		beq.w   loc_00B0B6
		move.b  (a1)+,d0
		ext.w   d0
		add.w   d3,d0
		jsr     sub_00B0E8(pc)
		bne.s   loc_00B044
		move.w  d0,(a2)+
		move.b  (a1)+,(a2)+
		addq.b  #$01,($FA02).w
		move.b  ($FA02).w,(a2)+
		move.b  (a1)+,d0
		lsl.w   #$08,d0
		move.b  (a1)+,d0
		add.w   $000E(a0),d0
		btst.b  #$04,$0001(a0)
		beq.s   loc_00B030
		ori.w   #$8000,d0
loc_00B030:
		move.w  d0,(a2)+
		move.b  (a1)+,d0
		ext.w   d0
		add.w   d2,d0
		jsr     sub_00B0FE(pc)
		bne.s   loc_00B044
		move.w  d0,(a2)+
		subq.b  #$01,($FA03).w
loc_00B044:
		dbf     d1,loc_00AFFA
		bra.s   loc_00B0B6
loc_00B04A:
		move.b  (a1)+,d1
		bmi.s   loc_00B0B6
		addq.w  #$0002,a1
		move.b  (a1)+,$0002(a0)
		move.b  (a1)+,$0003(a0)
		jsr     sub_00B118(pc)
loc_00B05C:
		tst.b   ($FA03).w
		beq.s   loc_00B0B6
		move.b  (a1)+,d0
		ext.w   d0
		add.w   d3,d0
		bsr.s   sub_00B0E8
		bne.s   loc_00B0B2
		move.w  d0,(a2)+
		move.b  (a1),d4
		move.b  (a1)+,(a2)+
		addq.b  #$01,($FA02).w
		move.b  ($FA02).w,(a2)+
		move.b  (a1)+,d0
		eori.b  #$08,d0
		lsl.w   #$08,d0
		move.b  (a1)+,d0
		add.w   $000E(a0),d0
		btst.b  #$04,$0001(a0)
		beq.s   loc_00B094
		ori.w   #$8000,d0
loc_00B094:
		move.w  d0,(a2)+
		move.b  (a1)+,d0
		add.b   d4,d4
		addq.b  #$08,d4
		andi.b  #$F8,d4
		add.b   d4,d0
		neg.b   d0
		ext.w   d0
		add.w   d2,d0
		bsr.s   sub_00B0FE
		bne.s   loc_00B0B2
		move.w  d0,(a2)+
		subq.b  #$01,($FA03).w
loc_00B0B2:
		dbf     d1,loc_00B05C
loc_00B0B6:
		move.w  a2,($FB04).w
		andi.b  #$7F,$0001(a0)
		btst.b  #$02,$0001(a0)
		beq.s   loc_00B0E6
		subq.b  #$01,$000D(a0)
		bne.s   loc_00B0E6
		move.b  $000C(a0),$000D(a0)
		addq.b  #$01,$000A(a0)
		move.b  ($FA40).w,d1
		cmp.b   $000A(a0),d1
		bhi.s   loc_00B0E6
		clr.b   $000A(a0)
loc_00B0E6:
		rts
