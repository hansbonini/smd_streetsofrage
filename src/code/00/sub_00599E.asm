; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00599E: 00599E-005A04 (confirmed: executed in the CDL runs)

sub_00599E:
		tst.b   $000B(a0)
		bne.s   loc_0059B2
		tst.l   ($DCD0).w
		beq.s   loc_0059B2
		bset.b  #$00,$0001(a0)
		rts
loc_0059B2:
		jsr     sub_006AA6(pc)
		movea.l #SpriteMap_070A78,a1
		move.w  #$025C,d1
		moveq.l #$00,d0
		move.b  $000B(a0),d0
		bne.s   loc_0059E6
		jsr     sub_00B1D6(pc)
		bset.b  #$00,$0001(a0)
		moveq.l #$00,d0
		jsr     sub_008454(pc)
		moveq.l #$09,d0
		tst.b   ($FA1C).w
		beq.s   loc_0059E2
		moveq.l #$0A,d0
loc_0059E2:
		jmp     sub_008454(pc)
loc_0059E6:
		add.w   d0,d0
		lea     loc_0059F6+$C(pc),a2
		tst.b   ($FA1C).w
		beq.s   loc_0059F6
		lea     data_005A0A(pc),a2
loc_0059F6:
		move.b  $00(a2,d0.w),$0030(a0)
		move.b  $01(a2,d0.w),d0
		jmp     sub_00B19A(pc)
