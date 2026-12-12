; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00A2EC: 00A2EC-00A378 (confirmed: executed in the CDL runs)

sub_00A2EC:
		cmp.b   $004B(a0),d1
		beq.s   loc_00A306
		move.b  d1,$004B(a0)
		moveq.l #$04,d0
		moveq.l #$00,d2
		moveq.l #$E4,d3
		jsr     sub_00A0C2(pc)
		move.b  #$08,$0050(a0)
loc_00A306:
		btst.b  #$04,$0031(a0)
		bne.s   loc_00A32C
		lea     (data_00A416).l,a2
		jsr     sub_00A378(pc)
		bmi.s   loc_00A31C
loc_00A31A:
		rts
loc_00A31C:
		bset.b  #$04,$0031(a0)
		jsr     sub_004D40(pc)
		moveq.l #$a3,d7
		jsr     sub_01069E(pc)
loc_00A32C:
		subq.b  #$01,$0050(a0)
		bne.s   loc_00A31A
		jsr     sub_0095CE(pc)
		moveq.l #$00,d0
		subq.w  #$0005,$0032(a0)
		move.w  #$0300,$0030(a0)
		clr.b   $004B(a0)
		bset.b  #$00,$0031(a0)
		move.b  #$00,$004A(a0)
		bclr.b  #$02,$0001(a0)
		move.l  #$00048000,$001C(a0)
		move.l  #$FFFA0000,$0024(a0)
		btst.b  #$01,$0009(a0)
		bne.s   loc_00A374
		neg.l   $001C(a0)
loc_00A374:
		jmp     sub_00991A(pc)
