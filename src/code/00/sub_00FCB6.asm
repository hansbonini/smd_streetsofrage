; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00FCB6: 00FCB6-00FE46 (traced: reached by the static sweep)

sub_00FCB6:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00FCF2
		bset.b  #$02,$0001(a0)
		move.w  #$0080,$0018(a0)
		move.l  #$FFF70000,$0024(a0)
		move.l  #$FFFF0000,$001C(a0)
		move.w  #$0018,$0054(a0)
		movea.w $0042(a0),a1
		btst.b  #$01,$0009(a1)
		beq.s   loc_00FCF2
		move.w  #$FFF8,$0054(a0)
loc_00FCF2:
		jsr     sub_00AA22(pc)
		beq.s   loc_00FD16
		cmpi.b  #$02,d7
		bne.s   loc_00FD0A
		bset.b  #$02,$0031(a0)
		bne.s   loc_00FD24
		jmp     loc_00FDE4(pc)
loc_00FD0A:
		move.b  #$01,$007C(a1)
		move.b  #$01,$007D(a1)
loc_00FD16:
		tst.b   ($FF18).w
		beq.w   loc_00FE3E
		bclr.b  #$02,$0031(a0)
loc_00FD24:
		movea.w $0042(a0),a1
		cmpi.b  #$27,$0000(a1)
		bne.w   loc_009E3E
		move.w  $0014(a1),$0014(a0)
		addq.w  #$0008,$0014(a0)
		move.w  $0010(a1),$0010(a0)
		move.l  $0054(a0),d0
		add.l   d0,$0010(a0)
		add.l   $001C(a0),d0
		move.l  d0,$0054(a0)
		btst.b  #$01,$0031(a0)
		bne.s   loc_00FD88
		jsr     sub_00973E(pc)
		cmpi.w  #$0080,$0018(a0)
		bcs.s   loc_00FDAE
		movea.w $0042(a0),a1
		tst.w   $0008(a1)
		beq.s   loc_00FD7A
		cmpi.w  #$0002,$0008(a1)
		bne.w   loc_00FE3E
loc_00FD7A:
		bset.b  #$01,$0031(a0)
		move.l  #$00040000,$001C(a0)
loc_00FD88:
		move.w  $0010(a1),d0
		moveq.l #$18,d1
		btst.b  #$01,$0009(a1)
		beq.s   loc_00FD98
		moveq.l #$F8,d1
loc_00FD98:
		add.w   d1,d0
		cmp.w   $0010(a0),d0
		bgt.s   loc_00FDAE
		cmpi.b  #$0B,$0030(a1)
		beq.s   loc_00FDB0
		move.w  #$0100,$0030(a0)
loc_00FDAE:
		rts
loc_00FDB0:
		bset.b  #$02,$0031(a1)
		bne.s   loc_00FDC0
		move.w  #$0200,$0030(a0)
		rts
loc_00FDC0:
		bset.b  #$03,$0031(a1)
		move.w  $0010(a1),$0010(a0)
		moveq.l #$F1,d0
		btst.b  #$01,$0009(a1)
		beq.s   loc_00FDD8
		moveq.l #$0F,d0
loc_00FDD8:
		add.w   d0,$0010(a0)
		move.w  #$0400,$0030(a0)
		rts
loc_00FDE4:
		jsr     (sub_000E46).l
		move.b  #$28,$0000(a1)
		cmpi.w  #$0004,($FF02).w
		bne.s   loc_00FDFE
		bset.b  #$04,$0001(a1)
loc_00FDFE:
		move.w  $0042(a0),$0042(a1)
		jsr     sub_009328(pc)
		move.l  $0004(a0),$0004(a1)
		move.w  $000E(a0),$000E(a1)
		move.w  $0008(a0),$0008(a1)
		move.w  #$0300,$0030(a1)
		move.l  #$FFFA0000,$0024(a1)
		moveq.l #$04,d0
		movea.w $0042(a0),a2
		btst.b  #$01,$0009(a2)
		bne.s   loc_00FE38
		moveq.l #$FC,d0
loc_00FE38:
		move.w  d0,$001C(a1)
		rts
loc_00FE3E:
		move.w  #$0300,$0030(a0)
		rts
