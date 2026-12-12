; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00DBCC: 00DBCC-00DD68 (confirmed: executed in the CDL runs)

sub_00DBCC:
		bset.b  #$00,$0031(a0)
		bne.w   loc_00DCA0
		moveq.l #$00,d0
		cmpi.b  #$20,$0000(a0)
		beq.s   loc_00DBEC
		cmpi.b  #$23,$0000(a0)
		beq.s   loc_00DBEC
		jsr     sub_0096C0(pc)
loc_00DBEC:
		move.w  #$0401,$000C(a0)
		bset.b  #$02,$0001(a0)
		movea.w $0042(a0),a1
		moveq.l #$00,d1
		bclr.b  #$02,$0031(a0)
		move.w  $0010(a0),d0
		cmp.w   $0010(a1),d0
		blt.s   loc_00DC16
		neg.l   d1
		bset.b  #$02,$0031(a0)
loc_00DC16:
		move.l  d1,$001C(a0)
		move.l  #$00030000,d0
		cmpi.b  #$05,$006E(a0)
		bcs.s   loc_00DC2E
		move.l  #$000A0000,d0
loc_00DC2E:
		cmpi.b  #$10,$006E(a0)
		bcs.s   loc_00DC3C
		move.l  #$000D0000,d0
loc_00DC3C:
		cmpi.w  #$0005,($FF02).w
		beq.s   loc_00DC70
		cmpi.w  #$0006,($FF02).w
		bne.s   loc_00DC56
		cmpi.w  #$0388,$0010(a0)
		blt.s   loc_00DC70
		bra.s   loc_00DC6E
loc_00DC56:
		cmpi.w  #$0003,($FF02).w
		beq.s   loc_00DC6E
		cmpi.b  #$24,$0000(a0)
		beq.s   loc_00DC70
		cmpi.w  #$0038,$0014(a1)
		blt.s   loc_00DC70
loc_00DC6E:
		neg.l   d0
loc_00DC70:
		move.l  d0,$0020(a0)
		move.w  ($FB08).w,d0
		sub.w   $006C(a0),d0
		cmpi.w  #$0007,d0
		bcc.s   loc_00DC94
		btst.b  #$00,$006E(a0)
		bne.s   loc_00DC8E
		neg.l   $0020(a0)
loc_00DC8E:
		addq.b  #$01,$006E(a0)
		bra.s   loc_00DC9A
loc_00DC94:
		move.b  #$00,$006E(a0)
loc_00DC9A:
		move.w  ($FB08).w,$006C(a0)
loc_00DCA0:
		cmpi.b  #$24,$0000(a0)
		beq.s   loc_00DCB2
		jsr     sub_00A9BA(pc)
		bmi.w   loc_00DD24
		bra.s   loc_00DCB8
loc_00DCB2:
		jsr     sub_00E7B0(pc)
		bne.s   loc_00DD24
loc_00DCB8:
		jsr     sub_009E4C(pc)
		btst.b  #$01,$0031(a0)
		bne.s   loc_00DCEE
		tst.w   $0020(a0)
		bmi.s   loc_00DCD6
		cmpi.w  #$0058,$0014(a0)
		bgt.s   loc_00DCE2
		jmp     sub_009E68(pc)
loc_00DCD6:
		cmpi.w  #$0018,$0014(a0)
		blt.s   loc_00DCE2
		jmp     sub_009E68(pc)
loc_00DCE2:
		bset.b  #$01,$0031(a0)
		move.b  #$00,$0050(a0)
loc_00DCEE:
		tst.b   $0050(a0)
		beq.s   loc_00DD26
		subq.b  #$01,$0050(a0)
		movea.w $0042(a0),a1
		tst.w   $001C(a0)
		bpl.s   loc_00DD12
		moveq.l #$B0,d0
		add.w   $0010(a1),d0
		cmp.w   $0010(a0),d0
		bgt.s   loc_00DD1E
loc_00DD0E:
		jmp     sub_009F6A(pc)
loc_00DD12:
		moveq.l #$50,d0
		add.w   $0010(a1),d0
		cmp.w   $0010(a0),d0
		bgt.s   loc_00DD0E
loc_00DD1E:
		move.w  #$0100,$0030(a0)
loc_00DD24:
		rts
loc_00DD26:
		jsr     sub_0104D8(pc)
		andi.w  #$0003,d0
		lea     (data_01033A).l,a1
		move.b  $00(a1,d0.w),$0050(a0)
		jsr     sub_0104D8(pc)
		andi.w  #$0003,d0
		add.w   d0,d0
		add.w   d0,d0
		moveq.l #$00,d1
		lea     data_00DD68(pc),a1
		move.w  $00(a1,d0.w),d1
		lsl.l   #$08,d1
		btst.b  #$02,$0031(a0)
		beq.s   loc_00DD5C
		neg.l   d1
loc_00DD5C:
		move.l  d1,$001C(a0)
		move.w  $02(a1,d0.w),$000C(a0)
		rts
