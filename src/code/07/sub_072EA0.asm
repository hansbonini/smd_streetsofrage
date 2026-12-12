; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_072EA0: 072EA0-072F7C (confirmed: executed in the CDL runs)

sub_072EA0:
		subi.b  #$81,d0
		bcs.w   loc_072F72
		move.l  d0,-(a7)
		jsr     sub_072F8A(pc)
		move.l  (a7)+,d0
		lea     (SongTable).l,a0
		jsr     sub_072F82(pc)
		move.w  (a0),d0
		add.l   a0,d0
		move.l  d0,($00FFF014).l
		moveq.l #$00,d6
		moveq.l #$00,d1
		movea.l a0,a3
		adda.l  #$00000004,a3
		move.l  #$80000000,d0
		ori.w   #$0100,d0
		move.b  $0002(a0),d6
		subq.w  #$0001,d6
		movea.l #$00FFF040,a1
		lea     (SoundFmChannelSteps).l,a2
loc_072EEC:
		move.b  #$C0,$0014(a1)
		move.b  #$01,$000E(a1)
		move.b  #$30,$000C(a1)
		moveq.l #$00,d1
		move.b  (a2)+,d1
		swap    d1
		add.l   d1,d0
		move.l  d0,(a1)
		moveq.l #$00,d1
		move.b  (a3)+,d1
		lsl.w   #$08,d1
		move.b  (a3)+,d1
		ext.l   d1
		add.l   a0,d1
		move.l  d1,$0004(a1)
		move.b  (a3)+,$0003(a1)
		adda.w  #$0030,a1
		dbf     d6,loc_072EEC
		moveq.l #$00,d6
		move.b  $0003(a0),d6
		beq.w   loc_072F72
		subq.b  #$01,d6
		andi.l  #$0000FFFF,d0
		ori.l   #$80C00000,d0
loc_072F3C:
		moveq.l #$00,d1
		move.b  #$01,$000E(a1)
		move.b  #$30,$000C(a1)
		move.l  d0,(a1)
		move.w  (a3)+,d1
		add.l   a0,d1
		move.l  d1,$0004(a1)
		move.b  (a3)+,$0003(a1)
		move.b  (a3)+,$000B(a1)
		adda.w  #$0030,a1
		subi.l  #$00200000,d0
		dbf     d6,loc_072F3C
		bra.w   loc_072F72
loc_072F6E:
		jsr     sub_072F8A(pc)
loc_072F72:
		move.b  #$80,($00FFF009).l
		rts
