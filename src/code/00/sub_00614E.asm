; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00614E: 00614E-0061B2 (confirmed: executed in the CDL runs)

sub_00614E:
		tst.b   $007C(a0)
		beq.s   loc_0061AE
		tst.b   $0054(a0)
		bne.s   loc_0061AE
		move.b  #$01,$0054(a0)
		move.l  #SpriteMap_06FCAE,$0004(a0)
		moveq.l #$C0,d7
		jsr     sub_005976(pc)
		moveq.l #$02,d6
		moveq.l #$00,d0
loc_006172:
		jsr     sub_007EEA(pc)
		bne.s   loc_0061AE
		move.b  #$1E,$0000(a6)
		move.w  $0010(a0),$0010(a6)
		move.w  $0014(a0),$0014(a6)
		move.w  $0018(a0),$0018(a6)
		move.w  data_0061B2(pc,d0.w),$0024(a6)
		move.w  data_0061B8(pc,d0.w),$001C(a6)
		btst.b  #$01,$0009(a0)
		bne.s   loc_0061A8
		neg.w   $001C(a6)
loc_0061A8:
		addq.w  #$0002,d0
		dbf     d6,loc_006172
loc_0061AE:
		jmp     sub_005E2E(pc)
