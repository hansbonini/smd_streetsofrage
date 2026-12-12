; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01951A: 01951A-01953A (confirmed: executed in the CDL runs)

sub_01951A:
		move.w  d2,(a3)+
		moveq.l #$1F,d1
		movea.l $0032(a1),a6
		move.w  d1,(a3)+
loc_019524:
		moveq.l #$00,d0
		move.b  (a5)+,d0
		lsl.w   #$03,d0
		move.l  $00(a6,d0.w),(a3)+
		move.l  $04(a6,d0.w),$007C(a3)
		dbf     d1,loc_019524
		rts
