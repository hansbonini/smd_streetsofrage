; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00E20A: 00E20A-00E2DC (confirmed: executed in the CDL runs)

sub_00E20A:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00E28C
		bset.b  #$02,$0001(a0)
		moveq.l #$00,d0
		jsr     sub_0096C0(pc)
		move.b  #$01,$000A(a0)
		jsr     sub_0104D8(pc)
		move.b  ($FB09).w,d1
		andi.w  #$000F,d0
		andi.w  #$0007,d1
		lea     data_01033A(pc),a2
		lea     data_010342(pc),a3
		cmpi.b  #$27,$0000(a0)
		bne.s   loc_00E24C
		lea     data_0102F2(pc),a2
		lea     data_0102FA(pc),a3
loc_00E24C:
		move.b  $00(a2,d1.w),$0050(a0)
		add.w   d0,d0
		lea     data_01031A(pc),a1
		move.b  $00(a1,d0.w),d2
		move.b  $01(a1,d0.w),d3
		ext.w   d2
		ext.w   d3
		jsr     sub_009654(pc)
		add.w   d2,$0060(a0)
		add.w   d3,$0062(a0)
		move.w  $0010(a0),d0
		andi.w  #$0003,d0
		add.w   d0,d0
		add.w   d0,d0
		move.w  $00(a3,d0.w),$0064(a0)
		move.w  $02(a3,d0.w),$000C(a0)
		jsr     sub_009604(pc)
loc_00E28C:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00E2D0
		cmpi.b  #$27,$0000(a0)
		beq.s   loc_00E2A0
		jsr     sub_00E102(pc)
		bne.s   loc_00E2D0
loc_00E2A0:
		cmpi.b  #$01,$000A(a0)
		bne.s   loc_00E2D2
		btst.b  #$03,$0031(a0)
		beq.s   loc_00E2D8
		move.b  ($FB09).w,d0
		andi.w  #$0007,d0
		add.w   d0,d0
		lea     data_010352(pc),a1
		cmpi.b  #$27,$0000(a0)
		bne.s   loc_00E2CA
		lea     data_01030A(pc),a1
loc_00E2CA:
		move.w  $00(a1,d0.w),$0030(a0)
loc_00E2D0:
		rts
loc_00E2D2:
		bset.b  #$03,$0031(a0)
loc_00E2D8:
		jmp     sub_009E68(pc)
