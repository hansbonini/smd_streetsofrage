; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00991A: 00991A-009978 (confirmed: executed in the CDL runs)

sub_00991A:
		bset.b  #$00,$0031(a0)
		bne.s   loc_009966
		move.b  #$00,$004A(a0)
		moveq.l #$B2,d7
		jsr     sub_01069E(pc)
		move.w  #$0007,$001C(a0)
		move.w  #$FFF7,$0024(a0)
		tst.w   $0032(a0)
		bpl.s   loc_009948
		move.w  #$000A,$001C(a0)
		bsr.s   sub_00997E
loc_009948:
		bclr.b  #$00,$0048(a0)
		bset.b  #$02,$0001(a0)
		bset.b  #$06,$0031(a0)
		moveq.l #$06,d0
		jsr     sub_00969E(pc)
		bne.s   loc_009966
		neg.w   $001C(a0)
loc_009966:
		moveq.l #$00,d0
		move.b  $004A(a0),d0
		add.w   d0,d0
		lea     jtbl_009978(pc),a1
		adda.w  $00(a1,d0.w),a1
		jmp     (a1)
