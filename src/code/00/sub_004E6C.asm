; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_004E6C: 004E6C-004ED8 (confirmed: executed in the CDL runs)

sub_004E6C:
		moveq.l #$50,d6
		add.w   d7,$0032(a0)
		move.w  $0032(a0),d7
		beq.s   loc_004E88
		bmi.s   loc_004E82
		cmp.w   d6,d7
		bcs.s   loc_004E88
		move.w  d6,d7
		bra.s   loc_004E84
loc_004E82:
		moveq.l #$00,d7
loc_004E84:
		move.w  d7,$0032(a0)
loc_004E88:
		andi.l  #$0000FFFF,d7
		divu.w  #$0008,d7
		move.l  d7,d6
		andi.l  #$FFFF0000,d6
		swap    d6
		moveq.l #$0A,d5
		sub.w   d7,d5
		add.w   d5,d5
		lea     data_004ED8(pc),a1
		lea     ($00FF605A).l,a2
		lea     ($FC0C).w,a3
		cmpa.w  #$B800,a0
		beq.s   loc_004EC2
		lea     data_004F02(pc),a1
		lea     $0034(a2),a2
		lea     $0004(a3),a3
loc_004EC2:
		lea     $00(a1,d5.w),a1
		jsr     (sub_01048C).l
		move.l  (a1)+,(a2)+
		lsl.w   #$02,d6
		lea     data_004F2C(pc,d6.w),a2
		move.l  a2,(a3)
		rts
