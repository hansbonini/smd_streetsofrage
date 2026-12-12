; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_003BAE: 003BAE-003C6A (confirmed: executed in the CDL runs)

sub_003BAE:
		cmpi.b  #$01,$0000(a0)
		bne.s   loc_003BC4
		cmpi.b  #$45,$0000(a1)
		bne.s   loc_003BC4
		tst.l   $001C(a1)
		bne.s   loc_003BAC
loc_003BC4:
		moveq.l #$00,d4
		cmpi.b  #$11,$0000(a1)
		beq.s   loc_003C00
		cmpi.b  #$19,$0000(a1)
		beq.s   loc_003C00
		moveq.l #$08,d4
		cmpi.b  #$18,$0000(a1)
		beq.s   loc_003C00
		moveq.l #$10,d4
		cmpi.b  #$1D,$0000(a1)
		beq.s   loc_003C00
		moveq.l #$18,d4
		cmpi.b  #$1F,$0000(a1)
		beq.s   loc_003C00
		moveq.l #$20,d4
		cmpi.b  #$41,$0000(a1)
		beq.s   loc_003C00
		nop
loc_003C00:
		lea     data_003C6A(pc,d4.w),a2
		move.w  $0010(a1),d4
		add.w   (a2)+,d4
		cmp.w   d0,d4
		bcc.s   loc_003C66
		add.w   (a2)+,d4
		cmp.w   d4,d0
		bcc.s   loc_003C66
		move.w  $0014(a1),d4
		add.w   (a2)+,d4
		cmp.w   d1,d4
		bcc.s   loc_003C66
		add.w   (a2)+,d4
		cmp.w   d4,d1
		bcc.s   loc_003C66
		move.l  $001C(a0),d4
		sub.l   d4,$0010(a0)
		move.l  $0020(a0),d4
		sub.l   d4,$0014(a0)
		tst.l   $0020(a0)
		bne.s   loc_003C5A
		move.w  $0010(a1),d4
		cmp.w   $0010(a0),d4
		bcc.s   loc_003C52
		add.w   -$0008(a2),d4
		add.w   -$0006(a2),d4
		move.w  d4,$0010(a0)
		bra.s   loc_003C5A
loc_003C52:
		add.w   -$0008(a2),d4
		move.w  d4,$0010(a0)
loc_003C5A:
		clr.l   $0020(a0)
		clr.l   $001C(a0)
		moveq.l #$FF,d6
		rts
loc_003C66:
		moveq.l #$00,d6
		rts
