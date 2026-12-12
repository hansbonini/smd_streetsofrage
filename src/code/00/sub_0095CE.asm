; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0095CE: 0095CE-0095E8 (confirmed: executed in the CDL runs)

sub_0095CE:
		lea     ($FB24).w,a1
		moveq.l #$04,d0
loc_0095D4:
		tst.w   (a1)+
		beq.s   loc_0095E0
		dbf     d0,loc_0095D4
		moveq.l #$00,d0
		rts
loc_0095E0:
		move.w  a0,-(a1)
		addq.w  #$0001,($FB22).w
		rts
