; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0163D0: 0163D0-0164CA (traced: reached by the static sweep)

sub_0163D0:
		movea.w $0070(a0),a1
		jsr     sub_017A94(pc)
		move.b  $0063(a0),d1
		beq.s   loc_016426
		move.l  $004C(a0),d2
		cmp.l   $0018(a0),d2
		beq.s   loc_016400
		addi.l  #$00010000,$0024(a0)
		bne.s   loc_016440
		cmpi.b  #$02,d1
		bne.s   loc_016440
		addi.w  #$000C,$0008(a0)
		bra.s   loc_016440
loc_016400:
		subq.b  #$01,$0063(a0)
		beq.s   loc_01641C
		move.l  #$FFFD0000,$0024(a0)
		addq.w  #$0004,$0008(a0)
loc_016412:
		moveq.l #$a3,d7
		jsr     (sub_01069E).l
		bra.s   loc_016440
loc_01641C:
		clr.l   $001C(a0)
		clr.l   $0024(a0)
		bra.s   loc_016412
loc_016426:
		cmpi.w  #$000A,$0008(a0)
		bhi.s   loc_016440
		btst.b  #$00,$0062(a0)
		beq.s   loc_01643C
		subq.w  #$0002,$0010(a0)
		bra.s   loc_016440
loc_01643C:
		addq.w  #$0002,$0010(a0)
loc_016440:
		subq.b  #$01,$0062(a0)
		beq.s   loc_01644A
		jmp     sub_017AB8(pc)
loc_01644A:
		movea.w $0070(a0),a1
		move.b  $0066(a0),d1
		beq.s   loc_016470
		movea.w $0064(a0),a1
		move.b  #$04,$0030(a0)
		btst.l  #$01,d1
		beq.s   loc_01646A
		moveq.l #$0C,d0
		jmp     loc_01586A(pc)
loc_01646A:
		moveq.l #$10,d0
		jmp     loc_01586A(pc)
loc_016470:
		cmpi.w  #$000A,$0008(a0)
		bls.w   loc_017AAE
loc_01647A:
		clr.b   $0066(a0)
		move.b  #$05,$0030(a0)
		tst.w   $0032(a0)
		ble.s   loc_016498
		move.b  #$08,$0062(a0)
		move.w  #$001C,d0
		jmp     sub_01588A(pc)
loc_016498:
		move.b  #$6E,$0062(a0)
		btst.b  #$06,($FA05).w
		beq.s   loc_0164BC
		tst.b   $005D(a0)
		beq.s   loc_0164C4
		movea.w $005E(a0),a1
		tst.w   $0032(a1)
		bgt.s   loc_0164BC
		tst.b   $0058(a0)
		beq.s   loc_0164BE
loc_0164BC:
		rts
loc_0164BE:
		move.b  #$01,$0058(a1)
loc_0164C4:
		jmp     (sub_00949E).l
