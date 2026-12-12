; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_000208: 000208-0002A4 (confirmed: executed in the CDL runs)

sub_000208:
		tst.l   ($00A10008).l
loc_00020E:
		bne.w   sub_000308
		tst.w   ($00A1000C).l
		bne.s   loc_00020E
		lea     data_0002A4(pc),a5
		movem.l (a5)+,d5-d7/a0-a4
		move.b  -$10FF(a1),d0
		andi.b  #$0F,d0
		beq.s   loc_000234
		move.l  #$53454741,$2F00(a1)
loc_000234:
		move.w  (a4),d0
		moveq.l #$00,d0
		movea.l d0,a6
		move.l  a6,usp
		moveq.l #$17,d1
loc_00023E:
		move.b  (a5)+,d5
		move.w  d5,(a4)
		add.w   d7,d5
		dbf     d1,loc_00023E
		move.l  #$40000080,(a4)
		move.w  d0,(a3)
		move.w  d7,(a1)
		move.w  d7,(a2)
loc_000254:
		btst.b  d0,(a1)
		bne.s   loc_000254
		moveq.l #$27,d2
loc_00025A:
		move.b  (a5)+,(a0)+
		dbf     d2,loc_00025A
		move.w  d0,(a2)
		move.w  d0,(a1)
		move.w  d7,(a2)
loc_000266:
		move.l  d0,-(a6)
		dbf     d6,loc_000266
		move.l  #$81048F02,(a4)
		move.l  #$C0000000,(a4)
		moveq.l #$1F,d3
loc_00027A:
		move.l  d0,(a3)
		dbf     d3,loc_00027A
		move.l  #$40000010,(a4)
		moveq.l #$13,d4
loc_000288:
		move.l  d0,(a3)
		dbf     d4,loc_000288
		moveq.l #$03,d5
loc_000290:
		move.b  (a5)+,$0011(a3)
		dbf     d5,loc_000290
		move.w  d0,(a2)
		movem.l (a6),d0-d7/a0-a6
		move.w  #$2700,sr
		bra.s   sub_000308
