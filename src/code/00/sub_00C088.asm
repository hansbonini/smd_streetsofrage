; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C088: 00C088-00C100 (traced: reached by the static sweep)

sub_00C088:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_00C0BA
		move.w  #$0002,$0054(a0)
		movea.l $005E(a0),a1
		move.w  $0050(a0),d0
		move.w  #$8000,d2
		move.w  #$0080,d3
		moveq.l #$00,d7
		jsr     sub_00BA82(pc)
		moveq.l #$00,d0
		move.b  $0031(a0),d0
		cmp.b   $0058(a0),d0
		bhi.s   loc_00C0BA
		jmp     sub_012B02(pc)
loc_00C0BA:
		rts
loc_00C0BC:
		moveq.l #$00,d0
		move.b  $0059(a0),d0
		add.w   d0,d0
		lea     (TextPages_03F7D0).l,a1
		move.w  $00(a1,d0.w),d1
		lea     $00(a1,d1.w),a1
		move.l  a1,$005E(a0)
		add.w   d0,d0
		move.w  data_00C100(pc,d0.w),$0050(a0)
		move.w  $0050(a0),$0052(a0)
		move.w  data_00C102(pc,d0.w),d0
		move.b  d0,$0031(a0)
		move.b  #$00,$0058(a0)
		move.w  #$0002,$0054(a0)
		move.w  #$0000,$005A(a0)
		rts
