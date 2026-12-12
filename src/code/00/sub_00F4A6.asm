; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00F4A6: 00F4A6-00F53C (traced: reached by the static sweep)

sub_00F4A6:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00F4C0
		moveq.l #$00,d0
		jsr     sub_0096C0(pc)
		bset.b  #$02,$0001(a0)
		move.b  #$08,$0050(a0)
loc_00F4C0:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00F532
		bsr.s   sub_00F482
		bmi.s   loc_00F532
		bset.b  #$03,$0031(a0)
		bne.s   loc_00F51C
		move.w  ($E002).w,d0
		move.w  #$0120,d1
		btst.b  #$01,$0009(a0)
		bne.s   loc_00F4E4
		moveq.l #$20,d1
loc_00F4E4:
		add.w   d1,d0
		move.w  d0,$0060(a0)
		jsr     sub_0104D8(pc)
		andi.w  #$0007,d0
		lea     data_00F53C(pc),a1
		move.b  $00(a1,d0.w),d0
		move.w  d0,$0062(a0)
		jsr     sub_0104D8(pc)
		andi.w  #$0003,d0
		add.w   d0,d0
		add.w   d0,d0
		lea     (data_00DD68).l,a1
		move.w  $00(a1,d0.w),$0064(a0)
		move.w  $02(a1,d0.w),$000C(a0)
loc_00F51C:
		jsr     sub_009604(pc)
		beq.s   loc_00F52E
		subq.b  #$01,$0050(a0)
		beq.s   loc_00F534
		bclr.b  #$03,$0031(a0)
loc_00F52E:
		jmp     sub_009E68(pc)
loc_00F532:
		rts
loc_00F534:
		move.w  #$0E00,$0030(a0)
		rts
