; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_072A4E: 072A4E-072B06 (confirmed: executed in the CDL runs)

sub_072A4E:
		subq.b  #$01,$000E(a3)
		beq.s   loc_072A6A
		movea.l $0004(a3),a4
		move.b  $000E(a3),d0
		cmp.b   $000D(a3),d0
		beq.w   loc_072AF2
		move.l  a4,$0004(a3)
		rts
loc_072A6A:
		move.b  #$80,($00FFF008).l
		jsr     sub_073298(pc)
		tst.b   ($00A01FF6).l
		beq.s   loc_072A82
		bset.b  #$00,(a3)
loc_072A82:
		nop
		nop
		nop
		move.w  #$0000,($00A11100).l
		movea.l $0004(a3),a4
		btst.b  #$01,(a3)
		beq.s   loc_072AA4
		move.b  $0011(a3),$0010(a3)
		bclr.b  #$01,(a3)
loc_072AA4:
		move.b  (a4)+,d5
		cmpi.b  #$F0,d5
		bcs.s   loc_072AB2
		jsr     sub_0732EA(pc)
		bra.s   loc_072AA4
loc_072AB2:
		move.b  d5,$000E(a3)
		andi.b  #$7F,$000E(a3)
		tst.b   d5
		bmi.w   loc_072AF2
		beq.w   sub_073730
		move.b  (a4)+,d5
loc_072AC8:
		jsr     sub_073298(pc)
		tst.b   ($00A01FF6).l
		bne.s   loc_072AE0
		move.b  $0010(a3),($00A01FFF).l
		bclr.b  #$00,(a3)
loc_072AE0:
		nop
		nop
		nop
		move.w  #$0000,($00A11100).l
		bra.w   sub_072BC8
loc_072AF2:
		move.b  $0010(a3),$0011(a3)
		move.b  #$85,$0010(a3)
		bset.b  #$01,(a3)
		bra.w   loc_072AC8
