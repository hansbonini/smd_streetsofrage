; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0099A2: 0099A2-009AA6 (confirmed: executed in the CDL runs)

sub_0099A2:
		btst.b  #$02,$0031(a0)
		bne.w   loc_009A32
		btst.b  #$02,$0001(a0)
		beq.s   loc_0099C2
		cmpi.b  #$01,$000A(a0)
		bne.s   loc_0099C2
		bclr.b  #$02,$0001(a0)
loc_0099C2:
		btst.b  #$06,$0031(a0)
		beq.s   loc_0099E4
		btst.b  #$03,$0031(a0)
		bne.s   loc_0099E4
		move.l  #$00005400,d0
		tst.w   $001C(a0)
		bpl.s   loc_0099E0
		neg.l   d0
loc_0099E0:
		sub.l   d0,$001C(a0)
loc_0099E4:
		jsr     sub_009F22(pc)
		jsr     sub_00973E(pc)
		beq.w   loc_009A68
		jsr     sub_0092C8(pc)
		bset.b  #$03,$0031(a0)
		bne.s   loc_009A14
		tst.w   $0032(a0)
		bpl.s   loc_009A06
		jsr     sub_00997E(pc)
loc_009A06:
		bclr.b  #$02,$0001(a0)
		move.b  #$02,$000A(a0)
		bra.s   loc_009A72
loc_009A14:
		bset.b  #$04,$0031(a0)
		beq.s   loc_009A80
		jsr     sub_0095E8(pc)
		bset.b  #$02,$0031(a0)
		move.w  #$1010,$000C(a0)
		tst.w   $0032(a0)
		bmi.s   loc_009A6A
loc_009A32:
		jsr     sub_0092C8(pc)
		btst.b  #$02,$0001(a0)
		bne.s   loc_009A5A
		tst.b   ($FA1A).w
		bne.s   loc_009A68
		jsr     sub_0104D8(pc)
		andi.w  #$0003,d0
		lsl.b   #$01,d0
		addq.b  #$03,d0
		move.b  d0,$000D(a0)
		bset.b  #$02,$0001(a0)
loc_009A5A:
		cmpi.b  #$04,$000A(a0)
		bne.s   loc_009A68
		move.w  #$0100,$0030(a0)
loc_009A68:
		rts
loc_009A6A:
		move.w  #$0600,$0030(a0)
		rts
loc_009A72:
		cmpi.w  #$0006,$0024(a0)
		bcs.s   loc_009A86
		move.w  #$0006,$0024(a0)
loc_009A80:
		moveq.l #$a3,d7
		jsr     sub_01069E(pc)
loc_009A86:
		move.w  $0024(a0),d0
		subq.b  #$01,d0
		neg.w   d0
		move.w  d0,$0024(a0)
		move.l  #$00004000,d0
		tst.w   $001C(a0)
		bmi.s   loc_009AA0
		neg.l   d0
loc_009AA0:
		add.l   d0,$001C(a0)
		rts
