; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_003136: 003136-00322A (confirmed: executed in the CDL runs)

sub_003136:
		move.b  $0030(a0),d0
		andi.b  #$FE,d0
		cmpi.b  #$28,d0
		beq.w   loc_003226
		move.w  $0010(a0),d1
		addi.w  #$FFEC,d1
		move.w  d1,d2
		addi.w  #$0028,d2
		move.w  $0014(a0),d3
		addi.w  #$FFF0,d3
		move.w  d3,d4
		addi.w  #$0020,d4
		move.w  $0018(a0),d5
		addi.w  #$FFF8,d5
		move.w  d5,d6
		addq.w  #$0008,d6
		lea     ($B900).w,a1
		moveq.l #$43,d7
loc_003174:
		move.w  $0010(a1),d0
		cmp.w   d0,d1
		bgt.w   loc_00321E
		cmp.w   d0,d2
		blt.w   loc_00321E
		move.w  $0014(a1),d0
		cmp.w   d0,d3
		bgt.w   loc_00321E
		cmp.w   d0,d4
		blt.w   loc_00321E
		move.w  $0018(a1),d0
		cmp.w   d0,d5
		bgt.w   loc_00321E
		cmp.w   d0,d6
		blt.w   loc_00321E
		cmpi.b  #$08,$0000(a1)
		bcs.s   loc_0031EE
		cmpi.b  #$0D,$0000(a1)
		bcc.s   loc_0031EE
		tst.b   $0051(a1)
		bne.s   loc_0031EE
		cmpi.b  #$03,$0050(a1)
		bcc.s   loc_0031EE
		tst.b   $0060(a0)
		beq.s   loc_0031D0
		movea.w $005E(a0),a2
		clr.b   $0051(a2)
loc_0031D0:
		move.b  $0000(a1),$0060(a0)
		move.w  a1,$005E(a0)
loc_0031DA:
		move.w  a0,$0052(a1)
		move.b  #$01,$0051(a1)
		moveq.l #$28,d0
		jsr     sub_002DE6(pc)
		moveq.l #$FF,d7
		rts
loc_0031EE:
		cmpi.b  #$47,$0000(a1)
		beq.s   loc_0031DA
		cmpi.b  #$4B,$0000(a1)
		beq.s   loc_0031DA
		cmpi.b  #$4C,$0000(a1)
		beq.s   loc_0031DA
		cmpi.b  #$4F,$0000(a1)
		beq.s   loc_0031DA
		cmpi.b  #$3F,$0000(a1)
		beq.s   loc_0031DA
		cmpi.b  #$40,$0000(a1)
		beq.s   loc_0031DA
loc_00321E:
		lea     $0080(a1),a1
		dbf     d7,loc_003174
loc_003226:
		moveq.l #$00,d7
		rts
