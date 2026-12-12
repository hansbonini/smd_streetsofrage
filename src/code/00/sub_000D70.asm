; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_000D70: 000D70-000E46 (confirmed: executed in the CDL runs)

sub_000D70:
		bset.b  #$00,($FB14).w
		bne.s   loc_000D7E
		move.b  #$03,($FA4E).w
loc_000D7E:
		bset.b  #$01,($FB14).w
		bne.s   loc_000DC4
		subq.b  #$01,($FA4E).w
		bmi.s   loc_000DD8
		moveq.l #$00,d0
		moveq.l #$00,d7
		move.b  ($FA4E).w,d7
		lea     ($FA60).w,a1
		move.b  $00(a1,d7.w),d0
		beq.s   loc_000DCA
		moveq.l #$02,d6
		sub.b   d7,d6
		subq.b  #$01,d0
		move.b  d0,d1
		add.b   d0,d0
		add.b   d1,d0
		add.b   d6,d0
		addi.b  #$0B,d0
		jsr     (sub_008454).l
		btst.b  #$02,($FB14).w
		bne.s   loc_000DC4
		move.b  #$01,($FA4D).w
loc_000DC4:
		tst.l   ($DCD0).w
		bne.s   loc_000DD6
loc_000DCA:
		move.b  #$00,($FA4D).w
		bclr.b  #$01,($FB14).w
loc_000DD6:
		rts
loc_000DD8:
		bset.b  #$03,($FB14).w
		bne.s   loc_000DF4
		moveq.l #$00,d0
		move.b  ($FA63).w,d0
		beq.s   loc_000DF4
		addq.b  #$01,($FA4E).w
		jsr     (sub_008454).l
		bra.s   loc_000DC4
loc_000DF4:
		btst.b  #$06,($FA05).w
		bne.s   loc_000E22
		btst.b  #$02,($FB14).w
		bne.s   loc_000E0A
		move.b  #$01,($FA0D).w
loc_000E0A:
		cmpi.w  #$0006,($FF02).w
		beq.s   loc_000E1A
		move.w  #$0002,($FB14).w
		rts
loc_000E1A:
		move.w  #$0010,($FB14).w
		rts
loc_000E22:
		cmpi.w  #$0007,($FF02).w
		beq.s   loc_000E38
		bclr.b  #$01,($FA05).w
		move.w  #$0004,($FB14).w
		rts
loc_000E38:
		move.b  #$00,($FA72).w
		move.w  #$0014,($FB14).w
		rts
