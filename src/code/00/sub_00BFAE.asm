; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BFAE: 00BFAE-00BFF2 (traced: reached by the static sweep)

sub_00BFAE:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_00BFF0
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
		bhi.s   loc_00BFF0
		moveq.l #$00,d0
		move.b  $0059(a0),d0
		add.w   d0,d0
		move.w  data_00BFF2(pc,d0.w),$0054(a0)
		move.b  #$02,$0030(a0)
loc_00BFF0:
		rts
