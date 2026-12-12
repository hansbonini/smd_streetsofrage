; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0199C6: 0199C6-019AC0 (confirmed: executed in the CDL runs)

sub_0199C6:
		movem.l a1-a2,-(a7)
		lea     (StageLayerTable).l,a2
		adda.w  $00(a2,d0.w),a2
		movem.l a1,-(a7)
		lea     ($00FF8000).l,a1
		moveq.l #$00,d0
		movea.l (a2)+,a0
		movem.l d2/d5/d7/a1-a2/a4,-(a7)
		jsr     (sub_0085A2).l
		movem.l (a7)+,d2/d5/d7/a1-a2/a4
		movem.l (a7)+,a1
		move.w  (a2)+,$0044(a1)
		moveq.l #$00,d2
loc_0199FA:
		move.w  (a2)+,d7
		bmi.w   loc_019A6A
		move.w  d7,$46(a1,d2.w)
		move.w  $002E(a1),d6
		subq.w  #$0001,d6
		move.w  d6,$4A(a1,d2.w)
		move.l  (a2)+,$4C(a1,d2.w)
		move.w  (a2)+,$48(a1,d2.w)
		cmpi.w  #$0002,$0042(a1)
		beq.s   loc_019A70
		movea.l a4,a5
		lea     ($00FF8000).l,a0
		move.w  #$0140,d1
		cmpi.w  #$0007,($FF02).w
		bne.s   loc_019A36
		move.w  #$0130,d1
loc_019A36:
		movea.l a5,a6
		move.w  (a2)+,d0
		bmi.s   loc_019A5C
		mulu.w  #$0100,d0
		lea     $00(a0,d0.w),a3
		move.w  d7,d6
loc_019A46:
		moveq.l #$03,d4
loc_019A48:
		move.l  (a3)+,(a6)+
		dbf     d4,loc_019A48
		lea     $00(a6,d1.w),a6
		dbf     d6,loc_019A46
		lea     $0010(a5),a5
		bra.s   loc_019A36
loc_019A5C:
		move.w  (a2)+,d0
		lea     $00(a4,d0.w),a4
		addi.w  #$0012,d2
		jmp     loc_0199FA(pc)
loc_019A6A:
		movem.l (a7)+,a1-a2
		rts
loc_019A70:
		moveq.l #$05,d7
		moveq.l #$04,d6
		lea     ($00FF8000).l,a3
loc_019A7A:
		move.w  d6,d4
loc_019A7C:
		move.w  (a2)+,d0
		lsl.w   #$08,d0
		lea     $00(a3,d0.w),a1
		move.w  d7,d0
		add.w   d0,d0
		move.w  data_019ACA(pc,d0.w),d0
		lea     $00(a4,d0.w),a5
		move.w  d4,d0
		add.w   d0,d0
		move.w  data_019AC0(pc,d0.w),d0
		movem.l a1-a2,-(a7)
		lea     $00(a5,d0.w),a5
		moveq.l #$0F,d5
loc_019AA2:
		movea.l a5,a2
		jsr     (sub_01048C).l
		lea     $0050(a5),a5
		dbf     d5,loc_019AA2
		movem.l (a7)+,a1-a2
		dbf     d4,loc_019A7C
		dbf     d7,loc_019A7A
		bra.s   loc_019A6A
