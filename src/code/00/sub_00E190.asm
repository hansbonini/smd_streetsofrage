; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00E190: 00E190-00E20A (confirmed: executed in the CDL runs)

sub_00E190:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00E1BA
		jsr     sub_0092AC(pc)
		bne.s   loc_00E1F8
		bset.b  #$02,$0001(a0)
		move.w  #$0014,d0
		jsr     sub_0096C0(pc)
		btst.b  #$02,$0031(a0)
		beq.s   loc_00E1BA
		move.w  #$0404,$000C(a0)
loc_00E1BA:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00E1F8
		bne.s   loc_00E1FA
		btst.b  #$01,$0031(a0)
		bne.s   loc_00E1EA
		cmpi.b  #$06,$000A(a0)
		bne.s   loc_00E1EA
		bset.b  #$01,$0031(a0)
		moveq.l #$3E,d1
		btst.b  #$01,$0009(a0)
		beq.s   loc_00E1E4
		moveq.l #$3F,d1
loc_00E1E4:
		jsr     sub_00AD04(pc)
		beq.s   loc_00E1F2
loc_00E1EA:
		cmpi.b  #$09,$000A(a0)
		bne.s   loc_00E1F8
loc_00E1F2:
		move.w  #$0100,$0030(a0)
loc_00E1F8:
		rts
loc_00E1FA:
		cmpi.b  #$07,$000A(a0)
		bcs.s   loc_00E1EA
		move.b  #$01,$007D(a1)
		rts
