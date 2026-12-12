; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_004A5A: 004A5A-004B22 (confirmed: executed in the CDL runs)

sub_004A5A:
		move.w  $0008(a0),d0
		subi.w  #$0070,d0
		bcs.w   loc_004B20
		cmp.b   $0048(a0),d0
		bne.s   loc_004A78
		move.b  $000A(a0),d1
		cmp.b   $0047(a0),d1
		beq.w   loc_004B20
loc_004A78:
		andi.w  #$FFFC,d0
		cmpi.b  #$0C,d0
		bne.s   loc_004A8A
		tst.b   $004A(a0)
		beq.s   loc_004A8A
		moveq.l #$30,d0
loc_004A8A:
		moveq.l #$00,d1
		move.b  $0000(a1),d1
		cmpi.b  #$55,d1
		bcs.s   loc_004AAA
		cmpi.b  #$5B,d1
		bcc.w   loc_004B20
		subi.w  #$0055,d1
		lsl.w   #$02,d1
		movea.l data_004B22(pc,d1.w),a2
		bra.s   loc_004ACA
loc_004AAA:
		cmpi.b  #$30,d1
		bcs.s   loc_004AC6
		lea     data_004BE6(pc),a2
		beq.s   loc_004ACA
		lea     data_004BE6(pc),a2
		cmpi.b  #$33,d1
		beq.s   loc_004ACA
		lea     data_004C12(pc),a2
		bra.s   loc_004ACA
loc_004AC6:
		lea     data_004C3E(pc),a2
loc_004ACA:
		lsr.w   #$01,d0
		move.w  $00(a2,d0.w),d0
		bclr.l  #$0F,d0
		beq.s   loc_004B20
		lea     $00(a2,d0.w),a2
		moveq.l #$00,d0
		move.b  $0050(a0),d0
		move.b  $00(a2,d0.w),d0
		lea     $00(a2,d0.w),a2
		moveq.l #$00,d0
		move.b  $000A(a0),d0
		add.w   d0,d0
		lea     $00(a2,d0.w),a2
		move.b  (a2)+,d0
		ext.w   d0
		btst.b  #$01,$0009(a0)
		beq.s   loc_004B02
		neg.w   d0
loc_004B02:
		move.w  $0010(a1),d1
		add.w   d0,d1
		move.w  d1,$0010(a0)
		move.b  (a2)+,d0
		ext.w   d0
		move.w  $0018(a1),d1
		add.w   d0,d1
		move.w  d1,$0018(a0)
		move.w  $0014(a1),$0014(a0)
loc_004B20:
		rts
