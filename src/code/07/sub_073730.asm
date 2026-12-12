; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_073730: 073730-0737D6 (confirmed: executed in the CDL runs)

sub_073730:
		tst.b   $0001(a3)
		bmi.s   loc_073746
		tst.b   ($00FFF008).l
		bmi.w   loc_07375A
		jsr     sub_073102(pc)
		bra.s   loc_07374A
loc_073746:
		jsr     sub_0731A2(pc)
loc_07374A:
		tst.b   ($00FFF006).l
		beq.w   loc_07375A
		bset.b  #$06,(a3)
		bra.s   loc_07375E
loc_07375A:
		bclr.b  #$07,(a3)
loc_07375E:
		move.l  (a7)+,d0
		rts
loc_073762:
		bclr.b  #$06,(a3)
		bclr.b  #$07,(a3)
		movea.l a3,a5
		move.b  #$00,($00FFF000).l
		move.b  #$00,($00FFF001).l
		move.b  #$00,($00FFF006).l
		moveq.l #$00,d0
		move.b  $0001(a3),d0
		lea     SoundSlotTable(pc),a1
		subq.b  #$02,d0
		lsl.b   #$02,d0
		movea.l $00(a1,d0.w),a3
		bclr.b  #$00,(a3)
		bset.b  #$01,(a3)
		movea.l ($00FFF014).l,a0
		move.b  $000B(a3),d0
		jsr     sub_07367E(pc)
		cmpi.b  #$02,$0001(a3)
		bne.w   sub_0737E8
		btst.b  #$02,$0000(a3)
		beq.s   loc_0737CA
		moveq.l #$40,d1
		moveq.l #$27,d0
		jsr     sub_073286(pc)
		bra.w   sub_0737E8
loc_0737CA:
		moveq.l #$00,d1
		moveq.l #$27,d0
		jsr     sub_073286(pc)
		bra.w   sub_0737E8
