; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_019CC6: 019CC6-019D06 (confirmed: executed in the CDL runs)

sub_019CC6:
		move.w  $0002(a1),d0
		ext.l   d0
		move.w  $000E(a1),d1
		move.w  $002E(a1),d2
		subq.w  #$0001,d2
		move.w  $0044(a1),d7
		lea     $0046(a1),a2
loc_019CDE:
		move.w  d2,$0004(a2)
		move.l  d0,d3
		muls.w  $0006(a2),d3
		divs.w  $0008(a2),d3
		move.w  d3,$000A(a2)
		move.w  d3,$000C(a2)
		move.w  d1,$000E(a2)
		move.w  d1,$0010(a2)
		adda.w  #$0012,a2
		dbf     d7,loc_019CDE
		rts
