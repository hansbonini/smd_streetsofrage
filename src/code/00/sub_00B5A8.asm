; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00B5A8: 00B5A8-00B6D8 (confirmed: executed in the CDL runs)

sub_00B5A8:
		move.w  #$0000,($E00E).w
		move.w  #$0000,($E10E).w
		moveq.l #$01,d0
		move.l  #$00DF0000,d1
		jsr     sub_00BA5C(pc)
		move.l  #$01880000,d0
		move.l  #$00DF0000,d1
		jsr     sub_00BA5C(pc)
		moveq.l #$01,d7
		move.w  #$20D6,d6
		move.l  #$00800000,d4
loc_00B5DC:
		movem.l d7,-(a7)
		jsr     sub_00B9BA(pc)
		movem.l (a7)+,d7
		dbf     d7,loc_00B5DC
		moveq.l #$08,d7
		move.w  #$C39A,d6
		move.l  #$00800000,d4
		jsr     sub_00B9BA(pc)
		moveq.l #$01,d7
		move.w  #$044D,d6
		move.l  #$00800000,d4
loc_00B608:
		movem.l d7,-(a7)
		addi.b  #$09,d7
		btst.b  #$07,($00A10001).l
		bne.s   loc_00B61C
		addq.b  #$02,d7
loc_00B61C:
		jsr     sub_00B9BA(pc)
		movem.l (a7)+,d7
		dbf     d7,loc_00B608
		moveq.l #$00,d7
		btst.b  #$07,($00A10001).l
		bne.s   loc_00B636
		moveq.l #$01,d7
loc_00B636:
		moveq.l #$00,d0
		jsr     sub_012B0A(pc)
		move.b  #$8E,$0000(a1)
		move.b  d7,$0058(a1)
		moveq.l #$02,d0
		jsr     sub_012B0A(pc)
		move.b  #$6E,$0000(a1)
		move.b  #$01,$0058(a1)
		moveq.l #$02,d0
		jsr     sub_012B0A(pc)
		move.b  #$6F,$0000(a1)
		move.b  #$01,$0058(a1)
		moveq.l #$04,d7
loc_00B66C:
		moveq.l #$01,d0
		jsr     sub_012B0A(pc)
		move.b  data_00B6D8(pc,d7.w),$0000(a1)
		move.b  #$01,$0058(a1)
		dbf     d7,loc_00B66C
		btst.b  #$07,($00A10001).l
		bne.s   loc_00B6AC
		moveq.l #$01,d0
		jsr     sub_012B0A(pc)
		move.b  #$80,$0000(a1)
		move.b  #$01,$0058(a1)
		moveq.l #$01,d0
		jsr     sub_012B0A(pc)
		move.b  #$88,$0000(a1)
		bra.s   loc_00B6D0
loc_00B6AC:
		moveq.l #$01,d0
		jsr     sub_012B0A(pc)
		move.b  #$75,$0000(a1)
		move.b  #$01,$0058(a1)
		moveq.l #$01,d0
		jsr     sub_012B0A(pc)
		move.b  #$76,$0000(a1)
		move.b  #$01,$0058(a1)
loc_00B6D0:
		move.b  #$02,($FA0E).w
		rts
