; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00F2E6: 00F2E6-00F3A2 (traced: reached by the static sweep)

sub_00F2E6:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00F34A
		moveq.l #$20,d0
		jsr     sub_0096C0(pc)
		bclr.b  #$02,$0001(a0)
		jsr     sub_0104D8(pc)
		andi.w  #$000F,d0
		add.w   d0,d0
		lea     data_01031A(pc),a1
		move.b  $00(a1,d0.w),d2
		move.b  $01(a1,d0.w),d3
		ext.w   d2
		ext.w   d3
		jsr     sub_009654(pc)
		add.w   d2,$0060(a0)
		add.w   d3,$0062(a0)
		move.b  $0015(a0),d0
		andi.w  #$0003,d0
		add.w   d0,d0
		move.w  data_00F3AA(pc,d0.w),$0064(a0)
		move.w  ($FB08).w,d0
		andi.w  #$0003,d0
		move.b  data_00F3B2(pc,d0.w),d0
		ext.w   d0
		move.w  d0,$0024(a0)
		add.w   d0,$0018(a0)
		jsr     sub_009604(pc)
loc_00F34A:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00F388
		btst.b  #$02,$0031(a0)
		bne.s   loc_00F370
		jsr     sub_009E68(pc)
		beq.s   loc_00F386
		bset.b  #$02,$0031(a0)
		move.b  #$04,$0050(a0)
		move.b  #$01,$000A(a0)
loc_00F370:
		subq.b  #$01,$0050(a0)
		bne.s   loc_00F386
		move.b  $0011(a0),d0
		andi.w  #$0003,d0
		add.w   d0,d0
		move.w  data_00F3A2(pc,d0.w),$0030(a0)
loc_00F386:
		rts
loc_00F388:
		cmpi.b  #$02,$0030(a0)
		bne.s   loc_00F386
		moveq.l #$00,d0
		move.b  $0034(a1),d0
		sub.w   d0,$0032(a0)
		move.w  #$0300,$0030(a0)
		rts
