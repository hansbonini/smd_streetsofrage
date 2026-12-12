; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006B34: 006B34-006BD4 (confirmed: executed in the CDL runs)

sub_006B34:
		jsr     sub_00AA22(pc)
		beq.w   loc_006BD2
		cmpi.b  #$05,d7
		beq.s   loc_006B50
		cmpi.b  #$03,d7
		beq.s   loc_006BC2
		cmpi.b  #$02,d7
		bne.w   loc_006BD2
loc_006B50:
		andi.b  #$FE,$003A(a0)
		moveq.l #$C0,d7
		jsr     sub_006ACA(pc)
		jsr     sub_007E54(pc)
		move.b  #$0A,$0047(a0)
		move.b  #$03,$0030(a0)
		bset.b  #$02,$0001(a0)
		move.w  $0010(a0),d4
		subi.w  #$000C,d4
		move.w  $0014(a0),d5
		addq.w  #$0004,d5
		move.w  $0018(a0),d6
		moveq.l #$09,d3
		lea     data_006BD8(pc),a2
loc_006B8A:
		jsr     sub_007EEA(pc)
		bne.s   loc_006BC2
		subq.w  #$0008,d6
		move.w  #$1110,$0000(a6)
		move.w  d4,$0010(a6)
		move.w  d5,$0014(a6)
		move.w  d6,$0018(a6)
		move.l  (a2)+,$001C(a6)
		move.l  (a2)+,$0024(a6)
		move.b  (a2)+,$0031(a6)
		moveq.l #$00,d0
		move.b  (a2)+,d0
		move.b  data_006BD4(pc,d0.w),d0
		add.w   d0,$0010(a6)
		dbf     d3,loc_006B8A
		rts
loc_006BC2:
		cmpi.b  #$09,$0000(a1)
		beq.s   loc_006BD2
		clr.w   $007E(a1)
		clr.b   $007C(a1)
loc_006BD2:
		rts
