; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00284A: 00284A-0028A2 (confirmed: executed in the CDL runs)

sub_00284A:
		jsr     sub_00354E(pc)
		subq.b  #$01,$004E(a0)
		bne.s   loc_00286C
		cmpi.b  #$02,$000A(a0)
		beq.s   loc_00286E
		move.b  #$03,$004E(a0)
		addq.b  #$01,$000A(a0)
		move.b  #$01,$0051(a0)
loc_00286C:
		rts
loc_00286E:
		moveq.l #$20,d0
		btst.b  #$00,$0030(a0)
		beq.s   loc_00287A
		neg.w   d0
loc_00287A:
		add.w   d0,$0010(a0)
		jsr     sub_0034CA(pc)
		move.w  #$FFFD,$0024(a0)
		move.l  #$00038000,d0
		tst.w   $001C(a0)
		bmi.s   loc_002896
		neg.l   d0
loc_002896:
		move.l  d0,$001C(a0)
		move.b  #$01,$0045(a0)
		rts
