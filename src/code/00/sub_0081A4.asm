; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0081A4: 0081A4-0081DC (confirmed: executed in the CDL runs)

sub_0081A4:
		movem.l d0-d7/a0-a1/a3-a5,-(a7)
		lea     (sub_00826A).l,a3
loc_0081AE:
		lea     ($F600).w,a1
		move.w  (a0)+,d2
		lsl.w   #$01,d2
		bcc.s   loc_0081BC
		adda.w  #$000A,a3
loc_0081BC:
		lsl.w   #$02,d2
		movea.w d2,a5
		moveq.l #$08,d3
		moveq.l #$00,d2
		moveq.l #$00,d4
		bsr.w   sub_008280
		move.b  (a0)+,d5
		asl.w   #$08,d5
		move.b  (a0)+,d5
		move.w  #$0010,d6
		bsr.s   sub_0081DC
		movem.l (a7)+,d0-d7/a0-a1/a3-a5
		rts
