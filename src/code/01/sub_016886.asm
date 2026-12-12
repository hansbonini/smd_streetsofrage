; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_016886: 016886-0168A4 (traced: reached by the static sweep)

sub_016886:
		lea     data_0168A4(pc,d6.w),a2
		moveq.l #$00,d4
		move.b  $0000(a0),d4
		subi.b  #$55,d4
		add.w   d4,d4
		move.b  $00(a2,d4.w),d1
		move.b  $01(a2,d4.w),d2
		ext.w   d1
		ext.w   d2
		rts
