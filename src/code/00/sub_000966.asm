; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_000966: 000966-000A4E (confirmed: executed in the CDL runs)

sub_000966:
		moveq.l #$00,d0
		move.b  (a2),d0
		bclr.l  #$07,d0
		jsr     (sub_009350).l
		bne.w   loc_000A02
		move.b  (a2),d0
		bclr.l  #$07,d0
		subi.b  #$20,d0
		lea     data_000A4E(pc),a3
		move.b  $00(a3,d0.w),d0
		btst.b  #$06,($FA05).w
		bne.s   loc_0009E8
		tst.b   ($FA63).w
		bne.s   loc_0009E8
		moveq.l #$02,d6
		moveq.l #$00,d1
		tst.w   ($FF02).w
		bne.s   loc_0009A6
		moveq.l #$01,d6
		moveq.l #$01,d1
loc_0009A6:
		lea     ($FA60).w,a3
		adda.w  d1,a3
		move.l  d6,d7
loc_0009AE:
		cmp.b   (a3)+,d0
		beq.s   loc_0009CA
		dbf     d7,loc_0009AE
		lea     ($FA65).w,a3
		adda.w  d1,a3
		move.l  d6,d7
loc_0009BE:
		tst.b   (a3)+
		beq.s   loc_0009CA
		dbf     d7,loc_0009BE
loc_0009C6:
		moveq.l #$01,d7
		rts
loc_0009CA:
		move.b  d7,($FB3A).w
		move.b  d0,($FB3B).w
		subq.b  #$01,d0
		move.b  d0,d1
		add.b   d0,d0
		add.b   d1,d0
		add.b   d7,d0
		addi.b  #$0B,d0
		move.w  d0,($FB38).w
		moveq.l #$00,d7
		rts
loc_0009E8:
		cmpi.b  #$1E,($FA63).w
		beq.s   loc_0009C6
		moveq.l #$02,d7
		cmp.b   ($FA60).w,d0
		beq.s   loc_0009CA
		tst.b   ($FA65).w
		beq.s   loc_0009CA
		moveq.l #$01,d7
		rts
loc_000A02:
		move.b  $0003(a2),d0
		andi.w  #$000F,d0
		add.w   d0,d0
		move.w  d0,d1
		add.w   d0,d0
		add.w   d1,d0
		lea     (data_01C3A8).l,a6
		move.b  $01(a6,d0.w),d0
		cmp.b   ($FA63).w,d0
		beq.s   loc_000A36
		tst.b   ($FA68).w
		bne.s   loc_0009C6
		lea     ($FA66).w,a3
		tst.b   (a3)+
		bne.s   loc_0009C6
		tst.b   (a3)
		beq.s   loc_000A3C
		bra.s   loc_0009C6
loc_000A36:
		bset.b  #$05,($FA05).w
loc_000A3C:
		move.b  #$FF,($FB3A).w
		move.b  d0,($FB3B).w
		move.w  d0,($FB38).w
		moveq.l #$00,d7
		rts
