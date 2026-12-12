; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0043D2: 0043D2-00442C (confirmed: executed in the CDL runs)

sub_0043D2:
		tst.b   $0000(a0)
		beq.s   loc_00442A
		moveq.l #$00,d0
		move.b  $0030(a0),d0
		lsr.b   #$01,d0
		move.b  $00(a1,d0.w),d0
		bmi.s   loc_00440A
		tst.b   ($FA73).w
		bne.s   loc_00440A
		move.w  $0010(a0),d0
		move.w  ($E002).w,d1
		moveq.l #$20,d2
		move.w  #$0100,d3
		add.w   d2,d1
		cmp.w   d1,d0
		blt.s   loc_004406
		add.w   d3,d1
		cmp.w   d1,d0
		ble.s   loc_00440A
loc_004406:
		move.w  d1,$0010(a0)
loc_00440A:
		moveq.l #$02,d1
		move.w  $0014(a0),d0
		cmp.w   d1,d0
		blt.s   loc_004426
		moveq.l #$70,d1
		cmpi.w  #$0006,($FF02).w
		bne.s   loc_004422
		move.w  #$00A0,d1
loc_004422:
		cmp.w   d1,d0
		ble.s   loc_00442A
loc_004426:
		move.w  d1,$0014(a0)
loc_00442A:
		rts
