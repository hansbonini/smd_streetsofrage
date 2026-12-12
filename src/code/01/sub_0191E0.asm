; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0191E0: 0191E0-019282 (confirmed: executed in the CDL runs)

sub_0191E0:
		subq.w  #$0001,($FB34).w
		bne.s   loc_0191F0
		move.w  ($FB32).w,($FB34).w
		neg.l   ($FC18).w
loc_0191F0:
		lea     ($00FF5000).l,a2
		lea     ($00FF5100).l,a3
		move.w  #$001E,d7
loc_019200:
		move.l  (a3)+,(a2)+
		dbf     d7,loc_019200
		lea     ($00FF5100).l,a2
		lea     ($00FF5104).l,a3
		move.w  #$001E,d7
loc_019216:
		move.l  (a3)+,(a2)+
		dbf     d7,loc_019216
		move.l  ($FC18).w,d4
		add.l   d4,($FC1C).w
		move.l  ($FC1C).w,($00FF517C).l
		move.w  ($E002).w,d1
		neg.w   d1
		asr.w   #$01,d1
		moveq.l #$61,d7
		lea     ($00FF5800).l,a2
loc_01923C:
		move.w  d1,(a2)+
		dbf     d7,loc_01923C
		lea     ($00FF5000).l,a3
		moveq.l #$07,d7
loc_01924A:
		move.w  (a3)+,d2
		neg.w   d2
		asr.w   #$01,d2
		add.w   d1,d2
		move.w  d2,(a2)+
		addq.w  #$0002,a3
		dbf     d7,loc_01924A
		moveq.l #$17,d7
loc_01925C:
		move.w  (a3)+,d2
		neg.w   d2
		add.w   d1,d2
		move.w  d2,(a2)+
		addq.w  #$0002,a3
		dbf     d7,loc_01925C
		move.w  #$00FF,d7
		lea     ($00FF5A00).l,a2
		move.w  ($E002).w,d1
		neg.w   d1
loc_01927A:
		move.w  d1,(a2)+
		dbf     d7,loc_01927A
		rts
