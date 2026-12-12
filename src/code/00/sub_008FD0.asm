; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_008FD0: 008FD0-00904E (confirmed: executed in the CDL runs)

sub_008FD0:
		move.w  ($FF48).w,($00C00004).l
		move.w  #$2500,sr
		lea     ($FF4A).w,a1
		moveq.l #$09,d7
loc_008FE2:
		andi.b  #$3F,(a1)
		adda.w  #$000C,a1
		dbf     d7,loc_008FE2
		clr.w   ($FF02).w
		clr.w   ($FF04).w
		clr.l   ($FF08).w
		clr.l   ($FF0C).w
		clr.l   ($FF10).w
		clr.l   ($FF14).w
		clr.b   ($FF2A).w
		clr.b   ($FF22).w
		clr.b   ($FF25).w
		clr.b   ($FF34).w
		clr.b   ($FF26).w
		clr.b   ($FF27).w
		clr.b   ($FF36).w
		clr.w   ($FF38).w
		move.w  #$0083,d7
		jsr     sub_01069E(pc)
		jsr     (sub_010502).l
		jsr     sub_00B42E(pc)
		move.w  #$0002,($FF06).w
		move.w  ($FF46).w,($00C00004).l
		move.w  #$2700,sr
		addq.w  #$0002,($FF00).w
