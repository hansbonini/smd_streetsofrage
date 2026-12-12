; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00E47E: 00E47E-00E4D2 (confirmed: executed in the CDL runs)

sub_00E47E:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00E4A0
		moveq.l #$30,d0
		tst.b   $0040(a0)
		beq.s   loc_00E490
		moveq.l #$34,d0
loc_00E490:
		jsr     sub_0096C0(pc)
		bset.b  #$02,$0001(a0)
		move.w  #$0303,$000C(a0)
loc_00E4A0:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00E4D0
		btst.b  #$01,$0031(a0)
		bne.s   loc_00E4C2
		cmpi.b  #$01,$000A(a0)
		bne.s   loc_00E4C2
		bset.b  #$01,$0031(a0)
		moveq.l #$a7,d7
		jsr     sub_01069E(pc)
loc_00E4C2:
		cmpi.b  #$05,$000A(a0)
		bne.s   loc_00E4D0
		move.w  #$0100,$0030(a0)
loc_00E4D0:
		rts
