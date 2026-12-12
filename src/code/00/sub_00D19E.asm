; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D19E: 00D19E-00D206 (confirmed: executed in the CDL runs)

sub_00D19E:
		lea     ($00C00004).l,a2
		move.w  #$9011,(a2)
		moveq.l #$01,d7
		move.w  #$20D6,d6
		move.l  #$00800000,d4
loc_00D1B4:
		movem.l d7,-(a7)
		jsr     sub_00B9BA(pc)
		movem.l (a7)+,d7
		dbf     d7,loc_00D1B4
		move.w  #$0000,($E00E).w
		move.w  #$0000,($E10E).w
		moveq.l #$07,d7
		lea     ($00FF5E00).l,a1
		moveq.l #$00,d1
loc_00D1DA:
		jsr     (sub_0103D0).l
		dbf     d7,loc_00D1DA
		move.b  #$04,$0068(a0)
		moveq.l #$07,d0
		jsr     sub_00B736(pc)
		jsr     sub_00B82C(pc)
		moveq.l #$0F,d0
		jsr     sub_00B736(pc)
		jsr     sub_00B82C(pc)
		move.b  #$02,$0030(a0)
		rts
