; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0051D6: 0051D6-005218 (confirmed: executed in the CDL runs)

sub_0051D6:
		cmpi.b  #$01,$0000(a0)
		beq.s   loc_0051E0
		rts
loc_0051E0:
		jsr     sub_00AD2A(pc)
		tst.w   d6
		bne.s   loc_005216
		moveq.l #$08,d1
		cmpi.w  #$0006,($FF02).w
		bne.s   loc_0051F4
		moveq.l #$E8,d1
loc_0051F4:
		move.w  d1,d5
		jsr     sub_00AD18(pc)
		tst.w   d6
		bne.s   loc_005212
		move.w  d5,d1
		neg.w   d1
		jsr     sub_00AD18(pc)
		tst.w   d6
		bne.s   loc_005210
		addq.w  #$0008,d5
		move.w  d5,d1
		bra.s   loc_0051F4
loc_005210:
		neg.w   d5
loc_005212:
		add.w   d5,$0010(a0)
loc_005216:
		rts
