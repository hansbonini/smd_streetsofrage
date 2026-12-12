; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001218: 001218-00128A (confirmed: executed in the CDL runs)

sub_001218:
		move.w  ($FFC4).w,d0
		jsr     sub_0014F2(pc)
		bne.w   loc_00125A
		move.b  ($FC05).w,d1
		move.b  d1,d2
		andi.b  #$0C,d1
		beq.w   loc_001272
		moveq.l #$E1,d7
		jsr     (sub_01069E).l
		andi.b  #$08,d1
		bne.s   loc_001248
		subq.w  #$0001,d0
		bpl.s   loc_001252
		moveq.l #$48,d0
		bra.s   loc_001252
loc_001248:
		addq.w  #$0001,d0
		cmpi.w  #$0048,d0
		bls.s   loc_001252
		moveq.l #$00,d0
loc_001252:
		move.w  d0,($FFC4).w
		jmp     sub_0011D4(pc)
loc_00125A:
		moveq.l #$E1,d7
		jsr     (sub_01069E).l
		moveq.l #$0B,d0
		jsr     (sub_00A8B8).l
		move.w  #$2000,d4
		jmp     loc_0011D6(pc)
loc_001272:
		andi.b  #$F0,d2
		beq.s   loc_001288
		moveq.l #$00,d7
		move.w  ($FFC4).w,d7
		move.b  SoundTestIds(pc,d7.w),d7
		jmp     (sub_01069E).l
loc_001288:
		rts
