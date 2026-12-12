; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_072B5E: 072B5E-072BC8 (confirmed: executed in the CDL runs)

sub_072B5E:
		move.b  (a4)+,d5
		cmpi.b  #$F0,d5
		bcs.s   loc_072B6C
		jsr     sub_0732EA(pc)
		bra.s   sub_072B5E
loc_072B6C:
		jsr     sub_0731DE(pc)
		move.b  d5,$000E(a3)
		andi.b  #$7F,$000E(a3)
		tst.b   d5
		beq.w   sub_073730
		bpl.s   loc_072B88
		bset.b  #$01,(a3)
		bra.s   sub_072BC8
loc_072B88:
		move.b  (a4)+,d5
		move.b  d5,d0
		andi.w  #$000F,d0
		lea     (SoundFmPitch).l,a0
		lsl.w   #$01,d0
		move.w  $00(a0,d0.w),d1
		andi.w  #$0070,d5
		lsl.w   #$07,d5
		or.w    d5,d1
		btst.b  #$05,(a3)
		beq.s   loc_072BB0
		cmp.w   $0010(a3),d1
		beq.s   loc_072BC2
loc_072BB0:
		move.w  d1,$0010(a3)
		move.l  a4,$0004(a3)
		jsr     sub_072BD4(pc)
		jsr     sub_072C64(pc)
		rts
loc_072BC2:
		move.l  a4,$0004(a3)
		rts
