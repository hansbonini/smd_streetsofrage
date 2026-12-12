; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0011D4: 0011D4-001218 (confirmed: executed in the CDL runs)

sub_0011D4:
		moveq.l #$00,d4
loc_0011D6:
		move.w  ($FFC4).w,d0
		lea     (SoundTestNames).l,a1
		muls.w  #$000C,d0
		lea     $00(a1,d0.w),a6
		move.l  #$43A40003,d7
		moveq.l #$0A,d6
		moveq.l #$00,d5
loc_0011F2:
		lea     ($00C00000).l,a5
loc_0011F8:
		move.l  d7,($00C00004).l
		move.w  d6,d2
loc_001200:
		moveq.l #$00,d3
		move.b  (a6)+,d3
		or.w    d4,d3
		move.w  d3,(a5)
		dbf     d2,loc_001200
		addi.l  #$00800000,d7
		dbf     d5,loc_0011F8
		rts
