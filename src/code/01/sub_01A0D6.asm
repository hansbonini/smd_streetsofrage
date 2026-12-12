; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01A0D6: 01A0D6-01A166 (confirmed: executed in the CDL runs)

sub_01A0D6:
		tst.b   $0051(a1)
		beq.w   loc_01A164
		move.b  #$00,$0051(a1)
		moveq.l #$00,d0
		move.b  $0052(a1),d0
		beq.s   loc_01A124
		add.w   d0,d0
		move.w  d0,d1
		add.w   d0,d0
		add.w   d1,d0
		lea     (loc_01A124+$3C).l,a5
		move.w  #$0100,($00A11100).l
		move.l  #$93209402,(a0)
		move.l  $00(a5,d0.w),(a0)
		move.w  $04(a5,d0.w),(a0)
		move.l  d7,($FC00).w
		move.w  ($FC00).w,(a0)
		move.w  ($FC02).w,(a0)
		move.w  #$0000,($00A11100).l
loc_01A124:
		moveq.l #$00,d0
		move.b  $0053(a1),d0
		beq.s   loc_01A164
		add.w   d0,d0
		move.w  d0,d1
		add.w   d0,d0
		add.w   d1,d0
		lea     (SpriteDmaTable2).l,a5
		move.w  #$0100,($00A11100).l
		move.l  #$93009402,(a0)
		move.l  $00(a5,d0.w),(a0)
		move.w  $04(a5,d0.w),(a0)
		move.l  d6,($FC00).w
		move.w  ($FC00).w,(a0)
		move.w  ($FC02).w,(a0)
		move.w  #$0000,($00A11100).l
loc_01A164:
		rts
