; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_003A14: 003A14-003A30 (confirmed: executed in the CDL runs)

sub_003A14:
		moveq.l #$00,d0
		move.b  $000C(a0),d0
		add.w   d0,d0
		lea     data_003A30(pc),a2
		adda.w  $00(a2,d0.w),a2
		move.b  $000A(a0),d0
		move.b  $00(a2,d0.w),$000D(a0)
		rts
