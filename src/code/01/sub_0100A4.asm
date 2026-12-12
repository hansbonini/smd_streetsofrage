; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0100A4: 0100A4-0101DE (confirmed: executed in the CDL runs)

sub_0100A4:
		move.l  $001C(a0),d0
		add.l   d0,$0010(a0)
		move.l  $0020(a0),d0
		add.l   d0,$0014(a0)
		rts
loc_0100B6:
		bset.b  #$00,$0031(a0)
		bne.s   loc_0100C4
		bset.b  #$00,$0001(a0)
loc_0100C4:
		tst.b   ($FA1C).w
		bne.w   loc_010162
		tst.w   ($FB40).w
		beq.s   loc_010120
		lea     ($B800).w,a2
		lea     ($B900).w,a1
		move.w  #$001F,d7
		tst.b   ($FA41).w
		bne.s   loc_010122
loc_0100E4:
		move.b  (a1),d0
		beq.s   loc_010118
		btst.b  #$00,$0001(a1)
		bne.s   loc_010118
		jsr     sub_009350(pc)
		bne.s   loc_010118
		move.w  $0008(a1),d0
		bclr.l  #$01,d0
		cmpi.b  #$04,d0
		beq.s   loc_010118
		move.w  ($FB40).w,d0
		cmp.w   $0014(a1),d0
		bge.s   loc_010118
		move.w  #$0300,$0030(a1)
		move.w  a2,$003E(a1)
loc_010118:
		lea     $0080(a1),a1
		dbf     d7,loc_0100E4
loc_010120:
		rts
loc_010122:
		move.b  $0000(a1),d0
		beq.s   loc_010156
		btst.b  #$00,$0001(a1)
		bne.s   loc_010156
		jsr     sub_009350(pc)
		bne.s   loc_010156
		move.w  $0008(a1),d0
		bclr.l  #$01,d0
		cmpi.b  #$04,d0
		bne.s   loc_01014C
		cmpi.b  #$03,$000A(a1)
		bne.s   loc_010156
loc_01014C:
		move.w  #$0300,$0030(a1)
		move.w  a2,$003E(a1)
loc_010156:
		lea     $0080(a1),a1
		dbf     d7,loc_010122
		jmp     loc_009E3E(pc)
loc_010162:
		bset.b  #$02,$0031(a0)
		bne.s   loc_010176
		move.w  #$B900,($FB42).w
		move.b  #$30,($FA42).w
loc_010176:
		lea     ($B880).w,a2
		tst.b   ($FA41).w
		beq.s   loc_010120
		subq.b  #$01,($FA42).w
		bpl.s   loc_010120
		move.b  #$04,($FA42).w
		movea.w ($FB42).w,a1
loc_010190:
		move.b  $0000(a1),d0
		beq.s   loc_0101B8
		btst.b  #$00,$0001(a1)
		bne.s   loc_0101B8
		jsr     sub_009350(pc)
		bne.s   loc_0101B8
		move.w  #$0300,$0030(a1)
		move.w  a2,$003E(a1)
		lea     $0080(a1),a1
		move.w  a1,($FB42).w
		rts
loc_0101B8:
		lea     $0080(a1),a1
		cmpa.w  #$C900,a1
		bcc.s   loc_0101C4
		bra.s   loc_010190
loc_0101C4:
		jmp     loc_009E3E(pc)
loc_0101C8:
		lea     jtbl_0101DE(pc),a1
loc_0101CC:
		moveq.l #$00,d0
		move.b  $0030(a0),d0
		add.w   d0,d0
		move.w  $00(a1,d0.w),d0
		ext.l   d0
		adda.l  d0,a1
		jmp     (a1)
