; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0738D8: 0738D8-073964 (confirmed: executed in the CDL runs)

sub_0738D8:
		bclr.b  #$01,$0000(a3)
		bclr.b  #$04,$0000(a3)
		movea.l $0004(a3),a4
loc_0738E8:
		move.b  (a4)+,d5
		cmpi.b  #$F0,d5
		bcs.s   loc_0738F6
		jsr     sub_0732EA(pc)
		bra.s   loc_0738E8
loc_0738F6:
		move.b  d5,$000E(a3)
		andi.b  #$7F,$000E(a3)
		tst.b   d5
		beq.w   sub_073730
		bpl.w   loc_073916
		bset.b  #$01,(a3)
		jsr     sub_073A42(pc)
		bra.w   sub_072BC8
loc_073916:
		moveq.l #$00,d0
		moveq.l #$00,d5
		move.b  (a4)+,d5
		move.b  d5,$0014(a3)
		add.b   $0008(a3),d5
		move.b  d5,d0
		andi.b  #$0F,d5
		lsr.w   #$04,d0
		mulu.w  #$000C,d0
		add.w   d5,d0
		add.w   d0,d0
		lea     (SoundPsgPitch).l,a0
		move.w  $00(a0,d0.w),d4
		move.b  #$00,$0012(a3)
		btst.b  #$05,(a3)
		beq.s   loc_073950
		cmp.w   $0010(a3),d4
		beq.s   loc_07395E
loc_073950:
		move.w  d4,$0010(a3)
		jsr     sub_072BC8(pc)
		jsr     sub_073964(pc)
		rts
loc_07395E:
		move.l  a4,$0004(a3)
		rts
