; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_003614: 003614-003664 (confirmed: executed in the CDL runs)

sub_003614:
		moveq.l #$00,d1
		move.b  $0050(a0),d1
		lsl.w   #$02,d1
		movea.l VelocityTable(pc,d1.w),a1
		move.b  $0030(a0),d1
		andi.b  #$FE,d1
		bclr.b  #$02,$0058(a0)
		bne.s   loc_00364A
		moveq.l #$00,d2
		move.b  $00(a1,d1.w),d2
		ext.w   d2
		swap    d2
		asr.l   #$04,d2
		btst.b  #$00,$0030(a0)
		beq.s   loc_003646
		neg.l   d2
loc_003646:
		move.l  d2,$001C(a0)
loc_00364A:
		bclr.b  #$02,$0058(a0)
		bne.s   loc_003662
		moveq.l #$00,d2
		move.b  $01(a1,d1.w),d2
		ext.w   d2
		swap    d2
		asr.l   #$04,d2
		move.l  d2,$0020(a0)
loc_003662:
		rts
