; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0095E8: 0095E8-009604 (confirmed: executed in the CDL runs)

sub_0095E8:
		lea     ($FB24).w,a1
		move.w  #$0004,d0
loc_0095F0:
		cmpa.w  (a1)+,a0
		beq.s   loc_0095FA
		dbf     d0,loc_0095F0
		rts
loc_0095FA:
		move.w  #$0000,-(a1)
		subq.w  #$0001,($FB22).w
		rts
