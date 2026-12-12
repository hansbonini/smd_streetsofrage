; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0028A2: 0028A2-00291E (confirmed: executed in the CDL runs)

sub_0028A2:
		jsr     sub_00354E(pc)
		subq.b  #$01,$004E(a0)
		bne.s   loc_0028E8
		tst.b   $000A(a0)
		bne.s   loc_0028D0
		bset.b  #$01,$0040(a0)
		bne.s   loc_0028D0
		moveq.l #$1E,d0
		btst.b  #$00,$0030(a0)
		beq.s   loc_0028C6
		neg.w   d0
loc_0028C6:
		add.w   d0,$0010(a0)
		addq.w  #$0008,$0018(a0)
		bra.s   loc_0028E2
loc_0028D0:
		cmpi.b  #$01,$000A(a0)
		beq.s   loc_0028EA
		addq.b  #$01,$000A(a0)
		move.b  #$01,$0051(a0)
loc_0028E2:
		move.b  #$03,$004E(a0)
loc_0028E8:
		rts
loc_0028EA:
		moveq.l #$20,d0
		btst.b  #$00,$0030(a0)
		beq.s   loc_0028F6
		neg.w   d0
loc_0028F6:
		add.w   d0,$0010(a0)
		jsr     sub_0034CA(pc)
		move.w  #$FFFD,$0024(a0)
		move.l  #$00038000,d0
		tst.w   $001C(a0)
		bmi.s   loc_002912
		neg.l   d0
loc_002912:
		move.l  d0,$001C(a0)
		move.b  #$01,$0045(a0)
		rts
