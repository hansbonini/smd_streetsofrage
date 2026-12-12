; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018B3C: 018B3C-018C22 (confirmed: executed in the CDL runs)

sub_018B3C:
		tst.b   $00B3(a1)
		bne.w   loc_018C20
		lea     $0044(a1),a6
		move.w  (a6)+,d7
loc_018B4A:
		move.w  $000A(a6),d0
		move.w  $000C(a6),d1
		eor.w   d1,d0
		andi.w  #$FFF0,d0
		beq.s   loc_018BAE
		cmp.w   $000A(a6),d1
		bcs.s   loc_018B76
		move.w  $000A(a6),d0
		subi.w  #$0060,d0
		move.w  $000E(a6),d1
		tst.b   $00B2(a1)
		beq.s   loc_018B74
		moveq.l #$00,d1
loc_018B74:
		bra.s   loc_018B8A
loc_018B76:
		move.w  $000C(a6),d0
		addi.w  #$01A0,d0
		move.w  $000E(a6),d1
		tst.b   $00B2(a1)
		beq.s   loc_018B8A
		moveq.l #$00,d1
loc_018B8A:
		move.w  $0000(a6),d5
		addq.w  #$0001,d5
		move.w  $0004(a6),d4
		addq.w  #$0001,d4
		lsl.w   #$04,d4
		lsl.w   #$04,d5
		move.w  $0002(a6),d6
		movem.l d7/a6,-(a7)
		jsr     sub_019656(pc)
		jsr     sub_01953A(pc)
		movem.l (a7)+,d7/a6
loc_018BAE:
		lea     $0012(a6),a6
		dbf     d7,loc_018B4A
		clr.w   (a4)
		lea     $0044(a1),a6
		move.w  (a6)+,d7
loc_018BBE:
		tst.b   $00B2(a1)
		bne.s   loc_018C20
		move.w  $000E(a6),d0
		move.w  $0010(a6),d1
		eor.w   d1,d0
		andi.w  #$FFF0,d0
		beq.s   loc_018C18
		cmp.w   $000E(a6),d1
		bcs.s   loc_018BE4
		move.w  $000A(a6),d0
		move.w  $000E(a6),d1
		bra.s   loc_018BF0
loc_018BE4:
		move.w  $000A(a6),d0
		move.w  $0010(a6),d1
		addi.w  #$0100,d1
loc_018BF0:
		subi.w  #$0060,d0
		move.w  $0000(a6),d5
		addq.w  #$0001,d5
		move.w  $0004(a6),d4
		addq.w  #$0001,d4
		lsl.w   #$04,d4
		lsl.w   #$04,d5
		move.w  $0002(a6),d6
		movem.l d7/a6,-(a7)
		jsr     sub_019656(pc)
		jsr     sub_01951A(pc)
		movem.l (a7)+,d7/a6
loc_018C18:
		lea     $0012(a6),a6
		dbf     d7,loc_018BBE
loc_018C20:
		rts
