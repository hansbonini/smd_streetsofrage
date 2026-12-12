; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_010B70: 010B70-010BB8 (confirmed: executed in the CDL runs)

sub_010B70:
		tst.b   ($FA4C).w
		beq.s   loc_010BB6
		movem.l a2,-(a7)
		moveq.l #$0F,d7
		moveq.l #$08,d6
		lea     data_010BB8(pc),a3
		cmpi.w  #$0007,($FF02).w
		bne.s   loc_010BA2
		lea     data_010C38(pc),a3
		moveq.l #$13,d7
		moveq.l #$0A,d6
		btst.b  #$07,($FF44).w
		beq.s   loc_010BA2
		moveq.l #$0F,d7
		moveq.l #$08,d6
		lea     data_010BF8(pc),a3
loc_010BA2:
		bsr.s   sub_010B2E
		sub.b   d6,($FA03).w
		add.b   d6,($FA02).w
		movem.l (a7)+,a2
		lsl.w   #$03,d6
		lea     $00(a2,d6.w),a2
loc_010BB6:
		rts
