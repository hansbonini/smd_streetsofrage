; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00837A: 00837A-008394 (confirmed: executed in the CDL runs)

sub_00837A:
		bra.s   sub_00835A
loc_00837C:
		subq.w  #$0001,a0
		cmpi.w  #$0010,d6
		bne.s   loc_008386
		subq.w  #$0001,a0
loc_008386:
		move.w  a0,d0
		lsr.w   #$01,d0
		bcc.s   loc_00838E
		addq.w  #$0001,a0
loc_00838E:
		movem.l (a7)+,d0-d7/a1-a5
		rts
