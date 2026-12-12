; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01953A: 01953A-019570 (confirmed: executed in the CDL runs)

sub_01953A:
		move.w  d2,(a4)+
		move.w  $0000(a6),d2
		cmpi.w  #$0002,$0042(a1)
		bne.s   loc_01954A
		moveq.l #$0F,d2
loc_01954A:
		move.w  d2,d0
		add.w   d0,d0
		addq.w  #$0001,d0
		move.w  d0,(a4)+
		movea.l $0032(a1),a6
		move.w  $002E(a1),d1
loc_01955A:
		moveq.l #$00,d0
		move.b  (a5),d0
		lsl.w   #$03,d0
		move.l  $00(a6,d0.w),(a4)+
		move.l  $04(a6,d0.w),(a4)+
		adda.w  d1,a5
		dbf     d2,loc_01955A
		rts
