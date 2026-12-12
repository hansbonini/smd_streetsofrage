; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_019AF4: 019AF4-019BD8 (confirmed: executed in the CDL runs)

sub_019AF4:
		move.l  $000E(a1),d6
		cmpi.w  #$0002,$0042(a1)
		beq.s   loc_019B74
		move.w  $0044(a1),d2
		movea.l a1,a0
loc_019B06:
		move.w  $0046(a0),d3
loc_019B0A:
		movem.l d2-d3/d6/a0-a3,-(a7)
		move.w  $0050(a0),d0
		subi.w  #$0060,d0
		move.w  $000E(a1),d1
		move.w  $002E(a1),d4
		lsl.w   #$04,d4
		move.w  #$0100,d5
		moveq.l #$00,d6
		jsr     sub_019656(pc)
		move.w  d2,(a3)+
		movea.l $0032(a1),a6
		moveq.l #$1F,d1
		move.w  d1,(a3)+
loc_019B34:
		moveq.l #$00,d0
		move.b  (a5)+,d0
		lsl.w   #$03,d0
		move.l  $00(a6,d0.w),(a3)+
		move.l  $04(a6,d0.w),$007C(a3)
		dbf     d1,loc_019B34
		lea     ($00C00004).l,a0
		lea     ($00C00000).l,a1
		jsr     sub_0196A4(pc)
		movem.l (a7)+,d2-d3/d6/a0-a3
		addi.w  #$0010,$000E(a1)
		dbf     d3,loc_019B0A
		adda.w  #$0012,a0
		dbf     d2,loc_019B06
		move.l  d6,$000E(a1)
		rts
loc_019B74:
		moveq.l #$0F,d2
loc_019B76:
		movem.l d2/d6/a1-a3,-(a7)
		movea.l a3,a4
		move.w  $0002(a1),d0
		subi.w  #$0060,d0
		move.w  $000E(a1),d1
		moveq.l #$00,d6
		move.w  #$0500,d4
		move.w  #$0600,d5
		jsr     sub_019656(pc)
		move.w  d2,(a3)+
		movea.l $0032(a1),a6
		moveq.l #$1F,d1
		move.w  d1,(a3)+
loc_019BA0:
		moveq.l #$00,d0
		move.b  (a5)+,d0
		lsl.w   #$03,d0
		move.l  $00(a6,d0.w),(a3)+
		move.l  $04(a6,d0.w),$007C(a3)
		dbf     d1,loc_019BA0
		lea     ($00C00004).l,a0
		lea     ($00C00000).l,a1
		jsr     sub_0196A4(pc)
		movem.l (a7)+,d2/d6/a1-a3
		addi.w  #$0010,$000E(a1)
		dbf     d2,loc_019B76
		move.l  d6,$000E(a1)
		rts
