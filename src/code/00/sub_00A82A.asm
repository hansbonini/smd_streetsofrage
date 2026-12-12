; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00A82A: 00A82A-00A85A (confirmed: executed in the CDL runs)

sub_00A82A:
		moveq.l #$03,d2
loc_00A82C:
		moveq.l #$00,d1
		move.b  d0,d1
		beq.s   loc_00A852
		muls.w  #$000A,d1
		movem.l d0-d2,-(a7)
		lea     EniLoadTable(pc),a1
		move.w  -$02(a1,d1.w),d0
		movea.l -$06(a1,d1.w),a0
		movea.l -$0A(a1,d1.w),a1
		jsr     sub_0082D2(pc)
		movem.l (a7)+,d0-d2
loc_00A852:
		ror.l   #$08,d0
		dbf     d2,loc_00A82C
		rts
