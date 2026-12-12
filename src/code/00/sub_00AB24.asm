; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00AB24: 00AB24-00AB88 (confirmed: executed in the CDL runs)

sub_00AB24:
		lea     (BoxTable).l,a5
		cmpi.b  #$58,$0000(a0)
		bne.s   loc_00AB38
		lea     (BoxTable58).l,a5
loc_00AB38:
		move.w  d1,d0
		add.w   d1,d1
		add.w   d1,d1
		add.w   d0,d1
		lea     $00(a5,d1.w),a3
		moveq.l #$00,d6
		move.w  $0010(a0),d1
		cmp.w   $0010(a1),d1
		blt.s   loc_00AB52
		moveq.l #$02,d6
loc_00AB52:
		bsr.s   sub_00AB88
		beq.s   loc_00AB86
		adda.w  #$0006,a2
		move.w  $0014(a0),d1
		moveq.l #$00,d0
		move.b  (a3)+,d0
		movem.l a3,-(a7)
		lea     (BoxPairTable).l,a3
		add.w   d0,d0
		lea     $00(a3,d0.w),a3
		bsr.s   sub_00AB88
		movem.l (a7)+,a3
		tst.b   d7
		beq.s   loc_00AB86
		adda.w  #$0006,a2
		move.w  $0018(a0),d1
		bra.s   sub_00AB88
loc_00AB86:
		rts
