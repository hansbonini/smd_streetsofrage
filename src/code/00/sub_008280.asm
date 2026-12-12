; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_008280: 008280-0082D2 (confirmed: executed in the CDL runs)

sub_008280:
		move.b  (a0)+,d0
loc_008282:
		cmpi.b  #$FF,d0
		bne.s   loc_00828A
		rts
loc_00828A:
		move.w  d0,d7
loc_00828C:
		move.b  (a0)+,d0
		cmpi.b  #$80,d0
		bcc.s   loc_008282
		move.b  d0,d1
		andi.w  #$000F,d7
		andi.w  #$0070,d1
		or.w    d1,d7
		andi.w  #$000F,d0
		move.b  d0,d1
		lsl.w   #$08,d1
		or.w    d1,d7
		moveq.l #$08,d1
		sub.w   d0,d1
		bne.s   loc_0082BA
		move.b  (a0)+,d0
		add.w   d0,d0
		move.w  d7,$00(a1,d0.w)
		bra.s   loc_00828C
loc_0082BA:
		move.b  (a0)+,d0
		lsl.w   d1,d0
		add.w   d0,d0
		moveq.l #$01,d5
		lsl.w   d1,d5
		subq.w  #$0001,d5
loc_0082C6:
		move.w  d7,$00(a1,d0.w)
		addq.w  #$0002,d0
		dbf     d5,loc_0082C6
		bra.s   loc_00828C
