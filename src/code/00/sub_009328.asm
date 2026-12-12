; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009328: 009328-009350 (confirmed: executed in the CDL runs)

sub_009328:
		move.w  $0010(a0),$0010(a1)
		move.w  $0014(a0),$0014(a1)
		move.w  $0018(a0),$0018(a1)
		rts
loc_00933C:
		moveq.l #$00,d0
		move.b  $0040(a0),d0
		andi.w  #$000F,d0
		add.w   d0,d0
		move.w  $00(a1,d0.w),$0030(a0)
		rts
