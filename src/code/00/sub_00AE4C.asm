; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00AE4C: 00AE4C-00AEEE (confirmed: executed in the CDL runs)

sub_00AE4C:
		tst.b   (a0)
		beq.s   loc_00AE8C
		btst.b  #$00,$0001(a0)
		bne.s   loc_00AE8C
		lea     ($E200).w,a1
		moveq.l #$00,d1
		move.w  $0014(a0),d0
		bmi.s   loc_00AE6C
		move.w  #$00F0,d1
		cmp.w   d0,d1
		bcc.s   loc_00AE72
loc_00AE6C:
		move.w  d1,$0014(a0)
		move.w  d1,d0
loc_00AE72:
		asl.w   #$03,d0
		andi.w  #$FFE0,d0
		lea     $00(a1,d0.w),a1
		cmpi.w  #$001E,(a1)
		bcc.s   loc_00AE8C
		addq.w  #$0002,(a1)
		moveq.l #$00,d1
		move.w  (a1),d1
		move.w  a0,$00(a1,d1.w)
loc_00AE8C:
		rts
loc_00AE8E:
		lea     ($B800).w,a0
		jmp     loc_00AE10(pc)
loc_00AE96:
		move.b  #$00,($FA02).w
		move.b  #$4F,($FA03).w
		lea     ($DA00).w,a2
		tst.b   ($FA04).w
		beq.s   loc_00AEBC
		lea     data_00AF36(pc),a1
		jsr     sub_01048C(pc)
		subq.b  #$02,($FA03).w
		addq.b  #$02,($FA02).w
loc_00AEBC:
		jsr     sub_010B70(pc)
		move.w  a2,($FB04).w
		lea     ($E9E0).w,a6
		moveq.l #$3F,d7
loc_00AECA:
		move.w  (a6),d0
		beq.s   loc_00AEDE
		moveq.l #$02,d6
		bsr.s   sub_00AEEE
loc_00AED2:
		movea.w $00(a6,d6.w),a0
		bsr.s   sub_00AF46
		addq.w  #$0002,d6
		subq.w  #$0002,(a6)
		bne.s   loc_00AED2
loc_00AEDE:
		lea     -$0020(a6),a6
		dbf     d7,loc_00AECA
		movea.w ($FB04).w,a2
		clr.l   (a2)
		rts
