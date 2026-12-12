; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_016DA0: 016DA0-016F42 (traced: reached by the static sweep)

sub_016DA0:
		andi.b  #$01,$0037(a0)
		bsr.s   sub_016D40
		jsr     sub_0179F8(pc)
		jsr     sub_017B0C(pc)
		jsr     sub_017C36(pc)
		jsr     sub_017CF2(pc)
		jsr     sub_017B52(pc)
		cmpi.b  #$06,$0067(a0)
		bcc.s   loc_016DE6
		movea.w $006E(a0),a2
		tst.b   (a2)
		beq.s   loc_016DE2
		tst.b   $0030(a2)
		beq.s   loc_016DE6
		cmpi.b  #$06,$0067(a0)
		beq.s   loc_016DE6
		cmpi.b  #$07,$0067(a0)
		beq.s   loc_016DE6
loc_016DE2:
		jsr     sub_017206(pc)
loc_016DE6:
		andi.b  #$FE,$006A(a0)
		move.w  $0028(a0),d1
		cmpi.w  #$0080,d1
		blt.s   loc_016DFC
		cmpi.w  #$01C0,d1
		blt.s   loc_016E54
loc_016DFC:
		move.l  #$00040000,$001C(a0)
		cmpi.w  #$0120,d1
		blt.s   loc_016E0E
		neg.l   $001C(a0)
loc_016E0E:
		move.l  #$00040000,$0020(a0)
		cmpi.w  #$0038,$0014(a1)
		bcs.s   loc_016E22
		neg.l   $0020(a0)
loc_016E22:
		move.b  #$48,$005C(a0)
		cmpi.b  #$02,$005D(a0)
		bne.s   loc_016E36
		move.b  #$46,$005C(a0)
loc_016E36:
		move.b  #$09,$0067(a0)
		moveq.l #$28,d0
		cmp.w   $0008(a0),d0
		beq.s   loc_016E50
		cmpi.w  #$002A,$0008(a0)
		beq.s   loc_016E50
		jsr     sub_01588A(pc)
loc_016E50:
		jmp     sub_017AB8(pc)
loc_016E54:
		tst.b   $0077(a0)
		bne.w   loc_016F3A
		move.w  $0050(a0),d2
		cmpi.w  #$0078,d2
		bcc.s   loc_016E6C
		bset.b  #$00,$006A(a0)
loc_016E6C:
		cmpi.b  #$08,$0067(a0)
		beq.s   loc_016EAE
		cmpi.w  #$0078,d2
		bcc.s   loc_016EAE
		cmpi.w  #$0028,d2
		bcs.s   loc_016EAE
		cmpi.w  #$0014,$0052(a0)
		bcc.s   loc_016EAE
loc_016E88:
		move.b  #$08,$0067(a0)
		move.l  #$00040000,$001C(a0)
		tst.b   $0060(a0)
		beq.s   loc_016EA0
		neg.l   $001C(a0)
loc_016EA0:
		tst.w   $0008(a0)
		beq.s   loc_016EAA
		jsr     sub_015888(pc)
loc_016EAA:
		jmp     sub_017AB8(pc)
loc_016EAE:
		move.w  $001C(a1),d1
		beq.s   loc_016EC8
		tst.b   $0060(a0)
		beq.s   loc_016EBC
		neg.w   d1
loc_016EBC:
		tst.w   d1
		bmi.s   loc_016EF0
		cmpi.w  #$0050,d2
		bcc.s   loc_016F3A
		bra.s   loc_016EF6
loc_016EC8:
		tst.b   $0060(a0)
		beq.s   loc_016ED8
		btst.b  #$01,$0031(a1)
		bne.s   loc_016EE8
		bra.s   loc_016EE0
loc_016ED8:
		btst.b  #$01,$0031(a1)
		beq.s   loc_016EE8
loc_016EE0:
		cmpi.w  #$0050,d2
		bcc.s   loc_016F3A
		bra.s   loc_016EF6
loc_016EE8:
		cmpi.w  #$0068,d2
		bcc.s   loc_016F3A
		bra.s   loc_016EF6
loc_016EF0:
		cmpi.w  #$0078,d2
		bcc.s   loc_016F3A
loc_016EF6:
		move.w  $0052(a0),d0
		tst.b   $0061(a0)
		beq.s   loc_016F08
		cmpi.w  #$0008,d0
		bcc.s   loc_016F3A
		bra.s   loc_016F0E
loc_016F08:
		cmpi.w  #$0010,d0
		bcc.s   loc_016F3A
loc_016F0E:
		clr.b   $0067(a0)
		clr.b   $0078(a0)
		addq.b  #$01,$0030(a0)
		moveq.l #$a6,d7
		jsr     (sub_01069E).l
		move.b  $000A(a0),d7
		moveq.l #$04,d0
		jsr     sub_01588A(pc)
		cmpi.b  #$02,d7
		beq.s   loc_016F38
		move.b  #$01,$000A(a0)
loc_016F38:
		rts
loc_016F3A:
		lea     jtbl_016F42(pc),a5
		jmp     loc_017A5C(pc)
