; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0084BA: 0084BA-008510 (confirmed: executed in the CDL runs)

sub_0084BA:
		tst.l   ($DCD0).w
		beq.s   loc_00850E
		tst.w   ($DD28).w
		bne.s   loc_00850E
		movea.l ($DCD0).w,a0
		lea     (sub_008254).l,a3
		lea     ($F600).w,a1
		move.w  (a0)+,d2
		bpl.s   loc_0084DC
		adda.w  #$000A,a3
loc_0084DC:
		andi.w  #$7FFF,d2
		move.w  d2,($DD28).w
		bsr.w   sub_008280
		move.b  (a0)+,d5
		asl.w   #$08,d5
		move.b  (a0)+,d5
		moveq.l #$10,d6
		moveq.l #$00,d0
		move.l  a0,($DCD0).w
		move.l  a3,($DD10).w
		move.l  d0,($DD14).w
		move.l  d0,($DD18).w
		move.l  d0,($DD1C).w
		move.l  d5,($DD20).w
		move.l  d6,($DD24).w
loc_00850E:
		rts
