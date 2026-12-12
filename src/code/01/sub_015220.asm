; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_015220: 015220-015266 (traced: reached by the static sweep)

sub_015220:
		movea.w $005C(a0),a1
		moveq.l #$00,d6
		move.b  $0050(a1),d6
		add.w   d6,d6
		lea     (data_035060).l,a4
		move.w  $00(a4,d6.w),d5
		lea     $00(a4,d5.w),a2
		move.w  $06(a4,d6.w),d5
		lea     $00(a4,d5.w),a3
		moveq.l #$00,d1
		move.b  $000A(a1),d1
		lsl.w   #$03,d0
		add.w   d1,d1
		add.w   d1,d0
		move.w  $00(a2,d0.w),d1
		move.w  $00(a3,d0.w),d2
		tst.w   d7
		bpl.s   loc_01525C
		neg.w   d1
loc_01525C:
		add.w   d1,$0010(a0)
		add.w   d2,$0018(a0)
		rts
