; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0085A2: 0085A2-008642 (confirmed: executed in the CDL runs)

sub_0085A2:
		subq.l  #$02,a7
		move.b  (a0)+,$0001(a7)
		move.b  (a0)+,(a7)
		move.w  (a7),d5
		moveq.l #$0F,d4
loc_0085AE:
		lsr.w   #$01,d5
		move.w  sr,d6
		dbf     d4,loc_0085C0
		move.b  (a0)+,$0001(a7)
		move.b  (a0)+,(a7)
		move.w  (a7),d5
		moveq.l #$0F,d4
loc_0085C0:
		move.w  d6,ccr
		bcc.s   loc_0085C8
		move.b  (a0)+,(a1)+
		bra.s   loc_0085AE
loc_0085C8:
		moveq.l #$00,d3
		lsr.w   #$01,d5
		move.w  sr,d6
		dbf     d4,loc_0085DC
		move.b  (a0)+,$0001(a7)
		move.b  (a0)+,(a7)
		move.w  (a7),d5
		moveq.l #$0F,d4
loc_0085DC:
		move.w  d6,ccr
		bcs.s   loc_00860C
		lsr.w   #$01,d5
		dbf     d4,loc_0085F0
		move.b  (a0)+,$0001(a7)
		move.b  (a0)+,(a7)
		move.w  (a7),d5
		moveq.l #$0F,d4
loc_0085F0:
		roxl.w  #$01,d3
		lsr.w   #$01,d5
		dbf     d4,loc_008602
		move.b  (a0)+,$0001(a7)
		move.b  (a0)+,(a7)
		move.w  (a7),d5
		moveq.l #$0F,d4
loc_008602:
		roxl.w  #$01,d3
		addq.w  #$0001,d3
		moveq.l #$FF,d2
		move.b  (a0)+,d2
		bra.s   loc_008622
loc_00860C:
		move.b  (a0)+,d0
		move.b  (a0)+,d1
		moveq.l #$FF,d2
		move.b  d1,d2
		lsl.w   #$05,d2
		move.b  d0,d2
		andi.w  #$0007,d1
		beq.s   loc_00862E
		move.b  d1,d3
		addq.w  #$0001,d3
loc_008622:
		move.b  $00(a1,d2.w),d0
		move.b  d0,(a1)+
		dbf     d3,loc_008622
		bra.s   loc_0085AE
loc_00862E:
		move.b  (a0)+,d1
		beq.s   loc_00863E
		cmpi.b  #$01,d1
		beq.w   loc_0085AE
		move.b  d1,d3
		bra.s   loc_008622
loc_00863E:
		addq.l  #$02,a7
		rts
