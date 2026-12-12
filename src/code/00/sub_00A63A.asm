; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00A63A: 00A63A-00A662 (confirmed: executed in the CDL runs)

sub_00A63A:
		lea     ($00C00004).l,a5
		moveq.l #$03,d2
loc_00A642:
		moveq.l #$00,d1
		move.b  d0,d1
		beq.s   loc_00A65A
		lsl.w   #$03,d1
		lea     ArtVramTable(pc),a0
		move.l  -$08(a0,d1.w),(a5)
		movea.l -$04(a0,d1.w),a0
		jsr     sub_008192(pc)
loc_00A65A:
		ror.l   #$08,d0
		dbf     d2,loc_00A642
		rts
