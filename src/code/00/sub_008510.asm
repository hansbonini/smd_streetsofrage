; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_008510: 008510-0085A2 (confirmed: executed in the CDL runs)

sub_008510:
		tst.w   ($DD28).w
		beq.s   loc_008590
		lea     ($00C00004).l,a4
		move.w  ($DCD4).w,d0
		andi.l  #$0000FFFF,d0
		lsl.l   #$02,d0
		lsr.w   #$02,d0
		ori.w   #$4000,d0
		swap    d0
		move.l  d0,(a4)
		subq.w  #$0004,a4
		movea.l ($DCD0).w,a0
		movea.l ($DD10).w,a3
		move.l  ($DD14).w,d0
		move.l  ($DD18).w,d1
		move.l  ($DD1C).w,d2
		move.l  ($DD20).w,d5
		move.l  ($DD24).w,d6
		lea     ($F600).w,a1
		move.w  #$0005,($DD2A).w
loc_00855A:
		movea.w #$0008,a5
		bsr.w   sub_00821E
		subq.w  #$0001,($DD28).w
		beq.s   loc_008592
		subq.w  #$0001,($DD2A).w
		bne.s   loc_00855A
		addi.w  #$00A0,($DCD4).w
		move.l  a0,($DCD0).w
		move.l  a3,($DD10).w
		move.l  d0,($DD14).w
		move.l  d1,($DD18).w
		move.l  d2,($DD1C).w
		move.l  d5,($DD20).w
		move.l  d6,($DD24).w
loc_008590:
		rts
loc_008592:
		lea     ($DCD0).w,a0
		moveq.l #$0B,d0
loc_008598:
		move.l  $0006(a0),(a0)+
		dbf     d0,loc_008598
		rts
