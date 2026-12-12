; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00B558: 00B558-00B5A0 (confirmed: executed in the CDL runs)

sub_00B558:
		jsr     sub_00B7F8(pc)
		lea     ($00C00004).l,a2
		move.w  #$9011,(a2)
		move.l  #$46200000,($00C00004).l
		lea     ($00FF2C00).l,a1
		lea     ($00C00000).l,a2
		moveq.l #$08,d7
loc_00B57E:
		jsr     (sub_010496).l
		dbf     d7,loc_00B57E
		moveq.l #$06,d7
loc_00B58A:
		moveq.l #$00,d0
		move.b  data_00B5A0(pc,d7.w),d0
		jsr     sub_00B736(pc)
		jsr     (sub_01053E).l
		dbf     d7,loc_00B58A
		bra.s   sub_00B5A8
