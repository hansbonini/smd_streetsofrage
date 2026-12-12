; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0026E2: 0026E2-0027CE (confirmed: executed in the CDL runs)

sub_0026E2:
		jsr     sub_0039E8(pc)
		cmpi.b  #$03,$000A(a0)
		bne.s   loc_002742
		tst.b   $0051(a0)
		beq.s   loc_0026FA
		jsr     sub_0027CE(pc)
		bne.s   loc_002716
loc_0026FA:
		moveq.l #$30,d1
		btst.b  #$00,$0030(a0)
		beq.s   loc_002706
		moveq.l #$d0,d1
loc_002706:
		jsr     (sub_00AD18).l
		cmpi.w  #$0060,d6
		beq.s   loc_002716
		tst.w   d6
		bne.s   loc_002742
loc_002716:
		moveq.l #$00,d1
		move.b  $0030(a0),d1
		andi.b  #$FE,d1
		moveq.l #$76,d0
		cmpi.b  #$78,$0030(a0)
		bcc.s   loc_00272E
		move.w  #$0080,d0
loc_00272E:
		btst.b  #$00,$0030(a0)
		bne.s   loc_002738
		addq.b  #$01,d0
loc_002738:
		jsr     sub_002C7E(pc)
		move.b  #$03,$000A(a0)
loc_002742:
		cmpi.b  #$06,$000A(a0)
		bne.s   loc_002788
		bset.b  #$07,$004B(a0)
		bne.s   loc_00278A
		move.b  $0030(a0),d0
		addq.b  #$01,d0
		andi.w  #$0001,d0
		moveq.l #$60,d1
		moveq.l #$02,d2
		cmpi.b  #$80,$0030(a0)
		bcc.s   loc_00276C
		moveq.l #$66,d1
		moveq.l #$03,d2
loc_00276C:
		movea.w $004C(a0),a1
		cmpi.b  #$01,$0000(a1)
		bne.s   loc_00277C
		move.b  d2,$007D(a1)
loc_00277C:
		add.b   d1,d0
		jsr     sub_002C7E(pc)
loc_002782:
		moveq.l #$a1,d7
		jmp     sub_0035D6(pc)
loc_002788:
		rts
loc_00278A:
		bchg.b  #$00,$0030(a0)
		move.b  $0060(a0),d0
		bne.s   loc_00279E
		moveq.l #$14,d0
		jsr     sub_002EE8(pc)
		bra.s   loc_0027A4
loc_00279E:
		moveq.l #$40,d0
		jsr     sub_002DE6(pc)
loc_0027A4:
		movea.w $004C(a0),a1
		cmpi.b  #$01,$0000(a1)
		beq.s   loc_0027B6
		clr.b   $007D(a0)
		bra.s   loc_002782
loc_0027B6:
		moveq.l #$F0,d0
		btst.b  #$00,$0030(a0)
		beq.s   loc_0027C2
		moveq.l #$10,d0
loc_0027C2:
		add.w   d0,$0010(a0)
		move.b  #$05,$007D(a1)
		bra.s   loc_002782
