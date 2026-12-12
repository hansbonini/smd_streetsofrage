; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00A5F4: 00A5F4-00A616 (confirmed: executed in the CDL runs)

sub_00A5F4:
		moveq.l #$03,d2
loc_00A5F6:
		moveq.l #$00,d1
		move.b  d0,d1
		beq.s   loc_00A60E
		lsl.w   #$02,d1
		movem.l d0-d2,-(a7)
		movea.l loc_00A60E+$4(pc,d1.w),a1
		jsr     sub_008064(pc)
		movem.l (a7)+,d0-d2
loc_00A60E:
		ror.l   #$08,d0
		dbf     d2,loc_00A5F6
		rts
