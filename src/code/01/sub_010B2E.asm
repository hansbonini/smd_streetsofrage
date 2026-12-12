; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_010B2E: 010B2E-010B70 (confirmed: executed in the CDL runs)

sub_010B2E:
		lea     ($00FF9800).l,a1
loc_010B34:
		move.l  (a3)+,(a1)+
		dbf     d7,loc_010B34
		lea     ($DA10).w,a2
loc_010B3E:
		move.l  (a2)+,d0
		tst.b   d0
		beq.s   loc_010B4C
		add.b   d6,d0
		move.l  d0,(a1)+
		move.l  (a2)+,(a1)+
		bra.s   loc_010B3E
loc_010B4C:
		move.l  d0,(a1)
		lea     ($00FF9800).l,a1
		lea     ($DA10).w,a2
		jsr     sub_010454(pc)
		jsr     sub_010454(pc)
		jsr     sub_010454(pc)
		jsr     sub_010454(pc)
		jsr     sub_01045C(pc)
		clr.l   (a2)
		rts
