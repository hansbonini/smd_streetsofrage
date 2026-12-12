; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00949E: 00949E-009566 (confirmed: executed in the CDL runs)

sub_00949E:
		lea     ($B800).w,a1
		tst.b   (a1)
		beq.s   loc_0094AC
		move.b  #$05,$007D(a1)
loc_0094AC:
		tst.b   $0080(a1)
		beq.s   loc_0094B8
		move.b  #$05,$00FD(a1)
loc_0094B8:
		moveq.l #$00,d1
		move.w  #$000C,($FB14).w
loc_0094C0:
		lea     ($B900).w,a1
		moveq.l #$1F,d7
loc_0094C6:
		move.b  (a1),d0
		beq.s   loc_009504
		btst.b  #$00,$0001(a1)
		bne.s   loc_009504
		tst.w   $000E(a1)
		beq.s   loc_009504
		jsr     sub_009350(pc)
		bne.s   loc_009504
		btst.b  #$07,$0048(a1)
		bne.s   loc_009504
		cmpi.b  #$06,$0030(a1)
		beq.s   loc_009504
		tst.b   d1
		bne.s   loc_00950E
		bset.b  #$01,$0037(a1)
		move.w  #$FFFF,$0032(a1)
		move.w  #$0300,$0030(a1)
loc_009504:
		lea     $0080(a1),a1
		dbf     d7,loc_0094C6
		rts
loc_00950E:
		move.w  ($B84C).w,d2
		beq.s   loc_009518
		cmp.w   a1,d2
		beq.s   loc_009504
loc_009518:
		move.w  ($B8CC).w,d2
		beq.s   loc_009522
		cmp.w   a1,d2
		beq.s   loc_009504
loc_009522:
		move.w  #$0300,$0030(a1)
		bset.b  #$00,$0031(a1)
		move.b  #$00,$004A(a1)
		move.w  #$0004,$001C(a1)
		move.w  #$FFF9,$0024(a1)
		bset.b  #$02,$0001(a1)
		move.b  #$00,$000A(a1)
		move.w  #$0006,$0008(a1)
		cmpi.w  #$0006,($FF02).w
		bcs.s   loc_009504
		move.w  #$0004,$0008(a1)
		neg.w   $001C(a1)
		bra.s   loc_009504
