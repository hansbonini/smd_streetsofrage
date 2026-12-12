; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01053E: 01053E-010576 (confirmed: executed in the CDL runs)

sub_01053E:
		lea     ($F400).w,a2
loc_010542:
		move.b  #$01,($FA01).w
loc_010548:
		move.w  (a6),d0
		andi.w  #$0010,d0
		move.w  (a6),d1
		rol.w   #$04,d1
		andi.w  #$000F,d1
		or.w    d1,d0
		move.w  (a6),d1
		andi.w  #$0100,d1
		lsr.w   #$03,d1
		or.w    d1,d0
		add.w   d0,d0
		move.w  (a6)+,d2
		move.w  d2,d1
		andi.w  #$0EEE,d1
		move.w  d1,$00(a2,d0.w)
		lsr.w   #$01,d2
		bcc.s   loc_010548
		rts
