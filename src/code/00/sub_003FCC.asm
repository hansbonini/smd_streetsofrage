; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_003FCC: 003FCC-0040A6 (confirmed: executed in the CDL runs)

sub_003FCC:
		btst.b  #$06,$0055(a0)
		beq.w   loc_0040A4
		tst.w   $0032(a0)
		beq.w   loc_0040A4
		tst.b   ($FA1F).w
		bne.w   loc_0040A4
		btst.b  #$00,$004B(a0)
		bne.w   loc_0040A4
		cmpi.w  #$0006,($FF02).w
		bne.s   loc_004010
		tst.b   ($FA0D).w
		bne.w   loc_0040A4
		tst.b   ($FA14).w
		bne.w   loc_0040A4
		tst.b   ($FA15).w
		bne.w   loc_0040A4
loc_004010:
		tst.b   ($FA1A).w
		bne.w   loc_0040A4
		moveq.l #$00,d0
		lea     ($FF21).w,a1
		cmpa.w  #$B800,a0
		beq.s   loc_00402A
		moveq.l #$01,d0
		lea     ($FF24).w,a1
loc_00402A:
		tst.b   (a1)
		beq.s   loc_0040A4
		subq.b  #$01,(a1)
		move.b  d0,($FA1C).w
		jsr     sub_004E14(pc)
		clr.b   ($FA51).w
		clr.b   ($FA41).w
		clr.w   ($FB40).w
		clr.b   ($FA44).w
		jsr     sub_009566(pc)
		move.w  #$0101,($FA1A).w
		lea     ($F400).w,a1
		lea     ($DD80).w,a2
		jsr     (sub_010454).l
		cmpi.w  #$0002,($FF02).w
		bne.s   loc_00406E
		move.w  #$0668,($DDDA).w
loc_00406E:
		cmpi.w  #$0006,($FF02).w
		beq.s   loc_0040A4
		clr.l   ($E00E).w
		clr.l   ($E10E).w
		clr.l   ($E012).w
		clr.l   ($E112).w
		cmpi.w  #$0004,($FF02).w
		bne.s   loc_0040A4
		move.l  #$FFFFF800,($E1AA).w
		move.w  #$1428,($E1A8).w
		move.l  #$00000000,($E1AE).w
loc_0040A4:
		rts
