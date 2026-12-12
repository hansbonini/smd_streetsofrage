; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00B9BA: 00B9BA-00BA02 (confirmed: executed in the CDL runs)

sub_00B9BA:
		moveq.l #$00,d0
		moveq.l #$00,d1
		moveq.l #$00,d2
		lsl.w   #$03,d7
		lea     (data_03F5B6).l,a1
		move.w  $04(a1,d7.w),d0
		move.b  $06(a1,d7.w),d1
		move.b  $07(a1,d7.w),d2
		movea.l $00(a1,d7.w),a1
		lsl.l   #$02,d0
		lsr.w   #$02,d0
		ori.w   #$4000,d0
		swap    d0
		lea     ($00C00004).l,a2
		lea     -$0004(a2),a3
loc_00B9EC:
		move.l  d0,(a2)
		move.w  d1,d3
loc_00B9F0:
		move.w  (a1)+,d5
		add.w   d6,d5
		move.w  d5,(a3)
		dbf     d3,loc_00B9F0
		add.l   d4,d0
		dbf     d2,loc_00B9EC
		rts
