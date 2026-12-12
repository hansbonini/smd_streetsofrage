; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_072C74: 072C74-072D04 (confirmed: executed in the CDL runs)

sub_072C74:
		add.w   $0022(a3),d4
loc_072C78:
		add.w   $0026(a3),d4
		btst.b  #$00,(a3)
		bne.s   loc_072CAC
		btst.b  #$02,(a3)
		bne.w   loc_072CAE
		move.w  d4,d1
		lsr.w   #$08,d1
		move.b  #$a4,d0
		jsr     sub_073298(pc)
		jsr     sub_0731FA(pc)
		move.b  d4,d1
		move.b  #$a0,d0
		jsr     sub_0731FA(pc)
		move.w  #$0000,($00A11100).l
loc_072CAC:
		rts
loc_072CAE:
		cmpi.b  #$02,$0001(a3)
		bne.w   loc_072CFA
		move.w  #$0003,d6
		tst.b   ($00FFF006).l
		beq.s   loc_072CCC
		lea     ($00FFF030).l,a5
		bra.s   loc_072CD2
loc_072CCC:
		lea     ($00FFF010).l,a5
loc_072CD2:
		lea     (SoundCh3Registers).l,a0
		jsr     sub_073298(pc)
loc_072CDC:
		move.w  d4,d3
		moveq.l #$00,d0
		move.b  (a5)+,d0
		add.w   d0,d3
		move.w  d3,d1
		lsr.w   #$08,d1
		move.b  (a0)+,d0
		jsr     sub_073206(pc)
		move.b  d3,d1
		subq.b  #$04,d0
		jsr     sub_073206(pc)
		dbf     d6,loc_072CDC
loc_072CFA:
		move.w  #$0000,($00A11100).l
		rts
