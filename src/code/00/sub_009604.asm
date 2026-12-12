; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009604: 009604-009648 (confirmed: executed in the CDL runs)

sub_009604:
		move.w  $0060(a0),d0
		move.w  $0062(a0),d1
		move.w  d0,d2
		move.w  d1,d3
		move.w  $0010(a0),d4
		move.w  $0014(a0),d5
		sub.w   d4,d2
		bpl.s   loc_00961E
		neg.w   d2
loc_00961E:
		cmpi.w  #$0004,d2
		bcc.s   loc_009630
		sub.w   d5,d3
		bpl.s   loc_00962A
		neg.w   d3
loc_00962A:
		cmpi.w  #$0004,d3
		bcs.s   loc_009644
loc_009630:
		move.w  $0064(a0),d6
		jsr     sub_00982C(pc)
		move.l  d0,$001C(a0)
		move.l  d1,$0020(a0)
		moveq.l #$00,d7
		rts
loc_009644:
		moveq.l #$01,d7
		rts
