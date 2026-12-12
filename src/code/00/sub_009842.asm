; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009842: 009842-0098E8 (confirmed: executed in the CDL runs)

sub_009842:
		moveq.l #$00,d2
		move.w  d0,d3
		eor.w   d4,d3
		sub.w   d4,d0
		bcc.s   loc_00985A
		andi.w  #$8000,d3
		bne.s   loc_009860
loc_009852:
		bset.l  #$00,d2
		neg.w   d0
		bra.s   loc_009860
loc_00985A:
		andi.w  #$8000,d3
		bne.s   loc_009852
loc_009860:
		sub.w   d5,d1
		bpl.s   loc_00986E
		tst.w   d5
		bmi.s   loc_00986E
		bset.l  #$01,d2
		neg.w   d1
loc_00986E:
		cmp.w   d0,d1
		bcs.s   loc_009878
		bset.l  #$02,d2
		exg.l   d0,d1
loc_009878:
		ext.l   d1
		lsl.l   #$06,d1
		tst.w   d0
		bne.s   loc_009884
		moveq.l #$00,d1
		bra.s   loc_009886
loc_009884:
		divu.w  d0,d1
loc_009886:
		andi.w  #$00FF,d1
		cmpi.b  #$40,d1
		bcs.s   loc_009894
		move.b  #$3F,d1
loc_009894:
		rts
loc_009896:
		lea     (data_02705E).l,a2
		andi.w  #$00FF,d1
		add.w   d1,d1
		add.w   d1,d1
		bne.s   loc_0098AE
		move.w  #$0000,d0
		move.w  d6,d1
		bra.s   loc_0098BC
loc_0098AE:
		adda.w  d1,a2
		move.w  (a2)+,d0
		move.w  (a2),d1
		mulu.w  d6,d0
		swap    d0
		mulu.w  d6,d1
		swap    d1
loc_0098BC:
		btst.l  #$02,d2
		beq.s   loc_0098C4
		exg.l   d0,d1
loc_0098C4:
		btst.l  #$01,d2
		beq.s   loc_0098CC
		neg.w   d0
loc_0098CC:
		swap    d0
		move.w  #$0000,d0
		asr.l   #$08,d0
		btst.l  #$00,d2
		beq.s   loc_0098DC
		neg.w   d1
loc_0098DC:
		swap    d1
		move.w  #$0000,d1
		asr.l   #$08,d1
		exg.l   d0,d1
		rts
