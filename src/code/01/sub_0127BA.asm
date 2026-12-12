; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0127BA: 0127BA-012832 (confirmed: executed in the CDL runs)

sub_0127BA:
		lea     ($FF4A).w,a5
		lea     ($FF56).w,a6
		moveq.l #$08,d7
loc_0127C4:
		movea.l a6,a4
		move.w  d7,d6
loc_0127C8:
		move.l  $0000(a5),d0
		move.l  d0,d5
		andi.l  #$3FFFFFFF,d0
		move.w  $0004(a5),d1
		move.l  $0006(a5),d3
		move.w  $000A(a5),d2
		move.l  (a4),d4
		andi.l  #$3FFFFFFF,d4
		cmp.l   d4,d0
		bhi.s   loc_01281C
		bne.s   loc_0127FE
		cmp.w   $000A(a4),d2
		bhi.s   loc_01281C
		bne.s   loc_0127FE
		cmp.w   $0004(a4),d1
		bhi.s   loc_01281C
		beq.s   loc_01281C
loc_0127FE:
		move.l  (a4),(a5)
		move.l  $0004(a4),$0004(a5)
		move.l  $0008(a4),$0008(a5)
		move.l  d5,$0000(a4)
		move.w  d1,$0004(a4)
		move.l  d3,$0006(a4)
		move.w  d2,$000A(a4)
loc_01281C:
		adda.w  #$000C,a4
		dbf     d6,loc_0127C8
		lea     $000C(a5),a5
		lea     $000C(a6),a6
		dbf     d7,loc_0127C4
		rts
