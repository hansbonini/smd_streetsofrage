; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00813C: 00813C-008192 (confirmed: executed in the CDL runs)

sub_00813C:
		move.b  #$00,(a1)
		nop
		nop
		move.b  (a1),d0
		move.b  d0,d3
		lsl.b   #$02,d0
		andi.b  #$C0,d0
		move.b  #$40,(a1)
		nop
		nop
		move.b  (a1),d1
		andi.b  #$3F,d1
		move.b  d1,d4
		or.b    d1,d0
		not.b   d0
		move.b  d0,d1
		move.b  (a0),d2
		eor.b   d2,d0
		tst.b   ($FF2A).w
		beq.s   loc_00817E
		movea.l (a2),a3
		andi.b  #$80,d1
		or.b    (a3)+,d1
		andi.b  #$80,d0
		or.b    (a3)+,d0
		move.l  a3,(a2)
loc_00817E:
		move.b  d1,(a0)+
		and.b   d1,d0
		move.b  d0,(a0)+
		move.b  #$00,(a0)
		cmp.b   d3,d4
		bne.s   loc_008190
		move.b  #$01,(a0)
loc_008190:
		rts
