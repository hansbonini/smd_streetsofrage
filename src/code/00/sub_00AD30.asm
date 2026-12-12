; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00AD30: 00AD30-00AD8E (confirmed: executed in the CDL runs)

sub_00AD30:
		add.w   $0010(a0),d1
		bpl.s   loc_00AD38
		moveq.l #$00,d1
loc_00AD38:
		add.w   $0018(a0),d3
		bpl.s   loc_00AD40
		moveq.l #$00,d3
loc_00AD40:
		add.w   $0014(a0),d2
		bpl.s   loc_00AD48
		moveq.l #$00,d2
loc_00AD48:
		move.w  d1,d4
		lsr.w   #$04,d1
		lsr.w   #$03,d2
		muls.w  ($E02E).w,d2
		add.w   d1,d2
		lea     ($00FFA000).l,a6
		move.b  $00(a6,d2.w),d7
		andi.b  #$0F,d4
		cmpi.b  #$08,d4
		bcc.s   loc_00AD6A
		lsr.b   #$04,d7
loc_00AD6A:
		andi.w  #$000F,d7
		move.w  d7,d6
		movea.l ($FC34).w,a6
		move.b  $00(a6,d7.w),d7
		add.w   d6,d6
		movea.l ($FC38).w,a6
		move.w  $00(a6,d6.w),d6
		cmp.w   d6,d3
		bcs.s   loc_00AD8A
		move.b  d7,d7
		rts
loc_00AD8A:
		moveq.l #$00,d7
		rts
