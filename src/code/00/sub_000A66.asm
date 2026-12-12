; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_000A66: 000A66-000B76 (confirmed: executed in the CDL runs)

sub_000A66:
		moveq.l #$00,d0
		move.b  (a2),d0
		bclr.l  #$07,d0
		jsr     (sub_009350).l
		bne.w   loc_000B24
		move.b  (a2),d0
		bclr.l  #$07,d0
		subi.b  #$20,d0
		lea     data_000A5A(pc),a3
		move.b  $00(a3,d0.w),d0
		add.b   $0003(a2),d0
		btst.b  #$06,($FA05).w
		bne.s   loc_000B0C
		tst.b   ($FA63).w
		bne.s   loc_000B0C
		lea     ($FA6A).w,a3
		bclr.l  #$07,d0
		bne.s   loc_000AC6
		moveq.l #$00,d1
		cmp.b   (a3)+,d0
		beq.s   loc_000ADC
		moveq.l #$01,d1
		cmp.b   (a3),d0
		beq.s   loc_000ADC
		lea     ($FA6D).w,a3
		moveq.l #$00,d1
		tst.b   (a3)+
		beq.s   loc_000ADC
		moveq.l #$01,d1
		tst.b   (a3)
		beq.s   loc_000ADC
loc_000AC2:
		moveq.l #$01,d7
		rts
loc_000AC6:
		tst.b   ($FA63).w
		bne.s   loc_000AC2
		moveq.l #$02,d1
		cmp.b   $0002(a3),d0
		beq.s   loc_000ADC
		lea     ($FA6F).w,a3
		tst.b   (a3)+
		bne.s   loc_000AC2
loc_000ADC:
		move.b  d1,($FB3C).w
		move.b  d0,($FB3D).w
		add.b   d0,d0
		add.b   d1,d1
		lea     (Palettes_01FACC).l,a3
		move.w  $00(a3,d0.w),d0
		lea     $00(a3,d0.w),a3
		cmpi.b  #$04,d1
		beq.s   loc_000B04
		move.w  $00(a3,d1.w),d1
		lea     $00(a3,d1.w),a3
loc_000B04:
		move.l  a3,($FC30).w
		moveq.l #$00,d7
		rts
loc_000B0C:
		bclr.l  #$07,d0
		bne.s   loc_000AC2
		moveq.l #$01,d1
		cmp.b   ($FA6B).w,d0
		beq.s   loc_000ADC
		tst.b   ($FA6E).w
		beq.s   loc_000ADC
		moveq.l #$01,d7
		rts
loc_000B24:
		move.b  #$02,($FB3C).w
		moveq.l #$00,d0
		move.b  $0003(a2),d0
		cmp.b   ($FA6C).w,d0
		beq.s   loc_000B42
		tst.b   ($FA6D).w
		bne.s   loc_000AC2
		tst.b   ($FA6F).w
		bne.s   loc_000AC2
loc_000B42:
		move.w  d0,d4
		andi.w  #$00F0,d4
		move.b  d0,($FB3D).w
		move.b  d0,($FA6A).w
		andi.w  #$000F,d0
		add.w   d0,d0
		move.w  d0,d1
		add.w   d0,d0
		add.w   d1,d0
		lea     (data_01C3A8).l,a6
		movea.l $02(a6,d0.w),a6
		lsr.w   #$04,d4
		add.w   d4,d4
		add.w   d4,d4
		move.l  $00(a6,d4.w),($FC30).w
		moveq.l #$00,d7
		rts
