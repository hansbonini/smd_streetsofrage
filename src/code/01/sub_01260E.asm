; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01260E: 01260E-012714 (confirmed: executed in the CDL runs)

sub_01260E:
		move.w  ($FF48).w,($00C00004).l
		move.w  #$2500,sr
		jsr     (sub_007FB8).l
		clr.w   ($FF06).w
		move.w  #$0003,($E000).w
		lea     (data_012922).l,a6
		jsr     (sub_01053E).l
		moveq.l #$02,d0
		jsr     (sub_00A63A).l
		move.l  #$00030201,d0
		jsr     (sub_00A8B8).l
		move.w  #$0258,($FB06).w
		jsr     sub_0127BA(pc)
		moveq.l #$8D,d7
		jsr     (sub_01069E).l
		move.w  ($FF46).w,($00C00004).l
		move.w  #$2700,sr
		moveq.l #$09,d4
		move.l  #$43940003,d7
		lea     ($FF4A).w,a6
loc_012674:
		movem.l d7,-(a7)
		move.w  #$201B,d5
		btst.b  #$07,(a6)
		bne.s   loc_01268E
		move.w  #$401B,d5
		btst.b  #$06,(a6)
		bne.s   loc_01268E
		moveq.l #$1B,d5
loc_01268E:
		moveq.l #$02,d6
		addq.w  #$0001,a6
		jsr     sub_012888(pc)
		moveq.l #$00,d6
		addi.l  #$00120000,d7
		addq.w  #$0001,a6
		jsr     sub_012888(pc)
		move.w  #$2000,d5
		bclr.b  #$07,-$0006(a6)
		bne.s   loc_0126BE
		move.w  #$4000,d5
		bclr.b  #$06,-$0006(a6)
		bne.s   loc_0126BE
		moveq.l #$00,d5
loc_0126BE:
		moveq.l #$02,d6
		addi.l  #$000C0000,d7
		addq.w  #$0001,a6
		movem.l a6,-(a7)
		cmpi.b  #$1B,(a6)+
		beq.s   loc_0126DE
		cmpi.b  #$1B,(a6)+
		beq.s   loc_0126DE
		cmpi.b  #$1B,(a6)+
		bne.s   loc_0126E2
loc_0126DE:
		clr.b   -$0001(a6)
loc_0126E2:
		movem.l (a7)+,a6
		jsr     sub_01290A(pc)
		moveq.l #$06,d6
		addi.l  #$000E0000,d7
		move.w  (a6)+,d0
		muls.w  #$0007,d0
		movea.l a6,a5
		lea     data_012714(pc,d0.w),a6
		jsr     sub_01290A(pc)
		movea.l a5,a6
		movem.l (a7)+,d7
		addi.l  #$01000000,d7
		dbf     d4,loc_012674
		rts
