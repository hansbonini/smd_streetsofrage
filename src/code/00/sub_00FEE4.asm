; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00FEE4: 00FEE4-01009C (traced: reached by the static sweep)

sub_00FEE4:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00FF3A
		move.b  #$00,$000A(a0)
		bclr.b  #$02,$0001(a0)
		movea.w $0042(a0),a1
		bset.b  #$04,$0031(a1)
		move.w  $0014(a1),$0014(a0)
		subq.w  #$0001,$0014(a0)
		move.w  $0018(a1),d0
		addi.w  #$FFC0,d0
		move.w  d0,$0018(a0)
		bclr.b  #$01,$0009(a0)
		moveq.l #$F0,d0
		btst.b  #$01,$0009(a1)
		beq.s   loc_00FF30
		bset.b  #$01,$0009(a0)
		moveq.l #$10,d0
loc_00FF30:
		move.w  $0010(a1),$0010(a0)
		add.w   d0,$0010(a0)
loc_00FF3A:
		btst.b  #$01,$0031(a0)
		bne.s   loc_00FF80
		movea.w $0042(a0),a1
		cmpi.b  #$01,$000A(a1)
		bne.w   loc_00FFD2
		bset.b  #$01,$0031(a0)
		bset.b  #$02,$0001(a0)
		addi.w  #$0010,$0018(a0)
		move.l  #$000A0000,d0
		move.w  #$0030,d2
		btst.b  #$01,$0009(a1)
		beq.s   loc_00FF78
		neg.l   d0
		neg.w   d2
loc_00FF78:
		move.l  d0,$001C(a0)
		add.w   d2,$0010(a0)
loc_00FF80:
		jsr     sub_00AA22(pc)
		beq.s   loc_00FFB8
		cmpi.b  #$01,d7
		beq.s   loc_00FFA2
		bset.b  #$04,$0031(a0)
		bne.s   loc_00FFBE
		cmpi.b  #$02,d7
		beq.w   loc_010044
		cmpi.b  #$05,d7
		beq.s   loc_00FFE0
loc_00FFA2:
		move.b  #$01,$007C(a1)
		move.b  #$01,$007D(a1)
		move.b  $0034(a0),$0056(a1)
		jmp     loc_009E3E(pc)
loc_00FFB8:
		bclr.b  #$04,$0031(a0)
loc_00FFBE:
		jsr     sub_00AD2A(pc)
		bne.s   loc_00FFCC
		jsr     sub_0097E6(pc)
		bne.w   sub_0100A4
loc_00FFCC:
		jmp     loc_009E3E(pc)
loc_00FFD0:
		rts
loc_00FFD2:
		move.b  $0009(a1),d0
		bclr.l  #$01,d0
		cmpi.b  #$14,d0
		beq.s   loc_00FFD0
loc_00FFE0:
		movea.w $003E(a0),a1
		movea.w $0052(a1),a1
		cmpa.w  #$B800,a1
		beq.s   loc_00FFF4
		cmpa.w  #$B880,a1
		bne.s   loc_010044
loc_00FFF4:
		move.b  $0030(a1),d0
		bclr.l  #$00,d0
		cmpi.b  #$48,d0
		bne.s   loc_010044
		bset.b  #$03,$0031(a0)
		bne.s   loc_010066
		jsr     sub_0104D8(pc)
		andi.w  #$0003,d0
		add.w   d0,d0
		lea     data_01009C(pc),a1
		move.w  $00(a1,d0.w),d1
		move.w  ($E002).w,d0
		tst.w   $001C(a0)
		bpl.s   loc_01002A
		addi.w  #$0140,d0
loc_01002A:
		move.w  $0010(a0),d4
		move.w  $0014(a0),d5
		move.w  #$0800,d6
		jsr     sub_00982C(pc)
		move.l  d0,$001C(a0)
		move.l  d1,$0020(a0)
		rts
loc_010044:
		btst.b  #$03,$0031(a0)
		bne.s   loc_010066
		bset.b  #$02,$0001(a0)
		move.l  #$FFFB0000,$0024(a0)
		neg.l   $001C(a0)
		move.w  #$0300,$0030(a0)
		rts
loc_010066:
		move.b  #$30,$0034(a0)
		lea     ($B800).w,a2
		cmpa.w  #$B800,a1
		bne.s   loc_01007A
		lea     ($B880).w,a2
loc_01007A:
		move.w  $0010(a2),d0
		move.w  $0014(a2),d1
		move.w  $0010(a0),d4
		move.w  $0014(a0),d5
		move.w  #$0400,d6
		jsr     sub_00982C(pc)
		move.l  d0,$001C(a0)
		move.l  d1,$0020(a0)
		rts
