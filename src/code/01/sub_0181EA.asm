; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0181EA: 0181EA-018310 (confirmed: executed in the CDL runs)

sub_0181EA:
		tst.b   ($B800).w
		beq.s   loc_018208
		cmpi.b  #$01,($B800).w
		beq.s   loc_018208
		move.b  #$01,($FF22).w
		clr.b   ($B800).w
		bclr.b  #$00,($FF18).w
loc_018208:
		tst.b   ($B880).w
		beq.s   loc_018226
		cmpi.b  #$01,($B880).w
		beq.s   loc_018226
		move.b  #$01,($FF25).w
		clr.b   ($B880).w
		bclr.b  #$01,($FF18).w
loc_018226:
		moveq.l #$8E,d7
		jsr     (sub_01069E).l
		moveq.l #$20,d0
		jsr     (sub_00A63A).l
		jsr     sub_010E42(pc)
		moveq.l #$00,d1
		lea     ($F480).w,a1
		jsr     (sub_0103D0).l
		jsr     sub_011564(pc)
		lea     ($00C00000).l,a1
		moveq.l #$00,d1
		move.l  #$70000003,($00C00004).l
		move.l  d1,(a1)
		move.l  d1,($DA00).w
		lea     (data_01DC0A).l,a6
		jsr     (sub_010538).l
		move.w  #$0040,($FB0C).w
		bclr.b  #$06,($FA05).w
		clr.b   ($F500).w
		clr.w   ($FB4C).w
		clr.b   ($FA77).w
		clr.b   ($DE00).w
		move.w  #$0004,($FF06).w
		move.w  #$0001,($E000).w
		move.w  #$8B00,($00C00004).l
		moveq.l #$00,d0
		btst.b  #$00,($FF18).w
		beq.s   loc_0182AC
		add.b   ($FF21).w,d0
loc_0182AC:
		btst.b  #$01,($FF18).w
		beq.s   loc_0182B8
		add.b   ($FF24).w,d0
loc_0182B8:
		lsl.l   #$08,d0
		lsl.l   #$08,d0
		addi.l  #$00010000,d0
		move.l  d0,($FC3C).w
		move.b  ($FB01).w,($FC42).w
		moveq.l #$00,d0
		move.b  ($FFC7).w,d0
		move.b  d0,($FC45).w
		cmpi.w  #$0007,($FF02).w
		bne.s   loc_0182FC
		add.w   d0,d0
		move.w  data_018334(pc,d0.w),d0
		moveq.l #$00,d6
		move.b  ($FF20).w,d6
		lea     ($FC4C).w,a4
		bsr.s   sub_018324
		moveq.l #$00,d6
		move.b  ($FF23).w,d6
		lea     ($FC50).w,a4
		bsr.s   sub_018324
loc_0182FC:
		moveq.l #$00,d0
		move.b  ($FF18).w,d0
		add.w   d0,d0
		lea     jtbl_018310(pc),a1
		move.w  -$02(a1,d0.w),d0
		adda.l  d0,a1
		jmp     (a1)
