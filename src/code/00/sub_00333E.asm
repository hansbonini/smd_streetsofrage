; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00333E: 00333E-0033C8 (confirmed: executed in the CDL runs)

sub_00333E:
		btst.b  #$01,$0059(a0)
		bne.w   sub_0033E2
		cmpi.b  #$50,$0030(a0)
		bcs.s   loc_003360
		cmpi.b  #$60,$0030(a0)
		bcc.s   loc_003360
		bset.b  #$01,$0059(a0)
		rts
loc_003360:
		tst.w   $0032(a0)
		bmi.s   loc_0033E4
		beq.s   loc_0033E4
		cmpi.b  #$01,$007C(a0)
		bne.s   sub_0033E2
		clr.b   $0037(a0)
		move.w  $004C(a0),d0
		beq.s   loc_0033B8
		movea.w d0,a1
		cmpi.b  #$01,$0000(a1)
		bne.s   loc_003392
		move.b  #$05,$007D(a1)
		bset.b  #$01,$0037(a0)
		bra.s   loc_0033B8
loc_003392:
		cmpi.b  #$78,$0030(a0)
		bcs.s   loc_0033AA
		cmpi.b  #$7E,$0030(a0)
		bcc.s   loc_0033AA
		bset.b  #$02,$0037(a1)
		bra.s   loc_0033B8
loc_0033AA:
		moveq.l #$00,d0
		move.b  $007D(a0),d0
		move.b  #$05,$007D(a0)
		bra.s   loc_0033BE
loc_0033B8:
		moveq.l #$00,d0
		move.b  $007D(a0),d0
loc_0033BE:
		add.w   d0,d0
		move.w  jtbl_0033C8(pc,d0.w),d0
		jmp     jtbl_0033C8(pc,d0.w)
