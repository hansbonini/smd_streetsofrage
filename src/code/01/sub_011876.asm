; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011876: 011876-0118DC (confirmed: executed in the CDL runs)

sub_011876:
		movea.w (a4)+,a3
		move.b  $0001(a6),d0
		cmp.b   $0000(a3),d0
		bne.s   loc_011888
		move.w  $0032(a3),d0
		bpl.s   loc_01188A
loc_011888:
		moveq.l #$00,d0
loc_01188A:
		lsl.w   #$02,d0
		cmpi.w  #$0051,d0
		bcs.s   loc_0118A8
		move.l  #$86FA86FA,d1
		cmpi.w  #$0061,d0
		bcs.s   loc_0118A4
		move.l  #$86FB86FB,d1
loc_0118A4:
		jmp     loc_010406(pc)
loc_0118A8:
		andi.l  #$0000007F,d0
		divu.w  #$0008,d0
		move.l  d0,d1
		andi.l  #$FFFF0000,d1
		swap    d1
		moveq.l #$0A,d2
		moveq.l #$0A,d3
		sub.w   d0,d2
		add.w   d2,d2
		lea     $00(a2,d2.w),a2
		subq.w  #$0001,d3
loc_0118CA:
		move.w  (a2)+,(a1)+
		dbf     d3,loc_0118CA
		lsl.w   #$02,d1
		lea     data_011930(pc),a5
		move.l  $00(a5,d1.w),(a4)
		rts
