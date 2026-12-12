; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00565C: 00565C-00568A (confirmed: executed in the CDL runs)

sub_00565C:
		lea     ($FF20).w,a4
		lea     ($FF08).w,a5
		cmpa.w  #$B800,a0
		beq.s   loc_005672
		lea     ($FF23).w,a4
		lea     ($FF10).w,a5
loc_005672:
		clr.l   (a5)
		moveq.l #$00,d7
		move.b  ($FF35).w,d7
		bne.w   sub_005952
		move.w  ($FFCA).w,d0
		add.w   d0,d0
		addq.w  #$0001,d0
		move.b  d0,(a4)
		rts
