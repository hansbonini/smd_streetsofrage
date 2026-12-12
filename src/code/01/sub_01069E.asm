; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01069E: 01069E-0106D6 (confirmed: executed in the CDL runs)

sub_01069E:
		movem.l d6/a6,-(a7)
		moveq.l #$02,d6
		lea     ($F00A).w,a6
loc_0106A8:
		cmp.b   (a6)+,d7
		beq.s   loc_0106C4
		dbf     d6,loc_0106A8
		moveq.l #$02,d6
		lea     ($F00A).w,a6
loc_0106B6:
		tst.b   (a6)
		beq.s   loc_0106C2
		addq.w  #$0001,a6
		dbf     d6,loc_0106B6
		bra.s   loc_0106C4
loc_0106C2:
		move.b  d7,(a6)
loc_0106C4:
		movem.l (a7)+,d6/a6
		rts
loc_0106CA:
		moveq.l #$00,d0
		move.b  $0050(a0),d0
		move.b  data_0106D6(pc,d0.w),d7
		bra.s   sub_01069E
