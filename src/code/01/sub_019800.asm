; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_019800: 019800-019848 (confirmed: executed in the CDL runs)

sub_019800:
		move.w  (a4),d0
		beq.s   loc_019818
		clr.w   (a4)+
		move.w  (a4)+,d7
loc_019808:
		move.w  d0,(a0)
		move.w  d4,(a0)
		move.l  (a4)+,(a1)
		add.w   d2,d0
		and.w   d3,d0
		dbf     d7,loc_019808
		bra.s   sub_019800
loc_019818:
		move.w  (a3),d0
		beq.s   loc_019846
		move.w  #$0000,(a3)+
		move.w  (a3)+,d7
		beq.s   loc_019846
		lea     $0080(a3),a4
		move.w  d0,d1
loc_01982A:
		move.w  d1,(a0)
		move.w  d4,(a0)
		move.l  (a3)+,(a1)
		move.w  d1,d6
		add.w   d2,d6
		move.w  d6,(a0)
		move.w  d4,(a0)
		move.l  (a4)+,(a1)
		addq.w  #$0004,d1
		and.w   d5,d1
		dbf     d7,loc_01982A
		movea.l a4,a3
		bra.s   loc_019818
loc_019846:
		rts
