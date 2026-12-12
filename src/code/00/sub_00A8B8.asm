; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00A8B8: 00A8B8-00A8DA (confirmed: executed in the CDL runs)

sub_00A8B8:
		moveq.l #$03,d2
loc_00A8BA:
		moveq.l #$00,d1
		move.b  d0,d1
		beq.s   loc_00A8D2
		lsl.w   #$02,d1
		movem.l d0-d2,-(a7)
		movea.l loc_00A8D2+$4(pc,d1.w),a1
		jsr     sub_0080DC(pc)
		movem.l (a7)+,d0-d2
loc_00A8D2:
		ror.l   #$08,d0
		dbf     d2,loc_00A8BA
		rts
