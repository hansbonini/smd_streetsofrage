; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00ABF8: 00ABF8-00AC78 (confirmed: executed in the CDL runs)

sub_00ABF8:
		lea     (BoxTable).l,a5
		move.w  d0,d2
		add.w   d0,d0
		add.w   d0,d0
		add.w   d2,d0
		lea     $00(a5,d0.w),a2
		cmpi.b  #$58,$0000(a0)
		bne.s   loc_00AC18
		lea     (BoxTable58).l,a5
loc_00AC18:
		move.w  d1,d2
		add.w   d1,d1
		add.w   d1,d1
		add.w   d2,d1
		lea     $00(a5,d1.w),a3
		move.w  $0010(a1),d0
		move.w  $0010(a0),d1
		moveq.l #$00,d6
		cmp.w   d0,d1
		blt.s   loc_00AC34
		moveq.l #$02,d6
loc_00AC34:
		bsr.s   sub_00AC78
		beq.s   loc_00AC76
		moveq.l #$00,d0
		moveq.l #$00,d1
		move.b  (a2)+,d1
		move.b  (a3)+,d0
		movem.l a2-a3,-(a7)
		lea     (BoxPairTable).l,a5
		add.w   d0,d0
		add.w   d1,d1
		lea     $00(a5,d0.w),a3
		lea     $00(a5,d1.w),a2
		move.w  $0014(a1),d0
		move.w  $0014(a0),d1
		bsr.s   sub_00AC78
		movem.l (a7)+,a2-a3
		tst.b   d7
		beq.s   loc_00AC76
		move.w  $0018(a1),d0
		move.w  $0018(a0),d1
		bsr.s   sub_00AC78
		beq.s   loc_00AC76
		moveq.l #$01,d7
loc_00AC76:
		rts
