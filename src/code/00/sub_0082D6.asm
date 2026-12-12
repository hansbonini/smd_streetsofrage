; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0082D6: 0082D6-008320 (confirmed: executed in the CDL runs)

sub_0082D6:
		movem.l d0-d7/a1-a5,-(a7)
		movea.w d0,a3
		move.b  (a0)+,d0
		ext.w   d0
		movea.w d0,a5
		move.b  (a0)+,d4
		lsl.b   #$03,d4
		movea.w (a0)+,a2
		adda.w  a3,a2
		movea.w (a0)+,a4
		adda.w  a3,a4
		move.b  (a0)+,d5
		asl.w   #$08,d5
		move.b  (a0)+,d5
		moveq.l #$10,d6
loc_0082F6:
		moveq.l #$07,d0
		move.w  d6,d7
		sub.w   d0,d7
		move.w  d5,d1
		lsr.w   d7,d1
		andi.w  #$007F,d1
		move.w  d1,d2
		cmpi.w  #$0040,d1
		bcc.s   loc_008310
		moveq.l #$06,d0
		lsr.w   #$01,d2
loc_008310:
		bsr.w   sub_008444
		andi.w  #$000F,d2
		lsr.w   #$04,d1
		add.w   d1,d1
		jmp     sub_00836C(pc,d1.w)
