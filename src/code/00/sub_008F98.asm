; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_008F98: 008F98-008FD0 (confirmed: executed in the CDL runs)

sub_008F98:
		addq.w  #$0001,($FB00).w
		move.w  ($FB00).w,d0
		andi.w  #$0003,d0
		bne.s   loc_008FAA
		subq.w  #$0002,($FB02).w
loc_008FAA:
		move.b  #$01,($FA01).w
		lea     (data_07224C).l,a0
		lea     ($F404).w,a1
		adda.w  ($FB02).w,a0
		move.l  (a0)+,(a1)+
		move.l  (a0)+,(a1)+
		move.l  (a0)+,(a1)+
		move.l  (a0)+,(a1)+
		move.l  (a0)+,(a1)+
		move.w  (a0)+,(a1)+
		move.w  ($FB02).w,d0
		rts
