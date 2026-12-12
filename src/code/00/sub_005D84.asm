; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_005D84: 005D84-005DDE (confirmed: executed in the CDL runs)

sub_005D84:
		cmpi.b  #$03,$0051(a0)
		bne.s   sub_005DDE
		moveq.l #$10,d0
		moveq.l #$30,d1
		moveq.l #$04,d2
		movea.w $0052(a0),a1
		cmpi.b  #$01,$0000(a1)
		beq.s   loc_005DA8
		btst.b  #$01,$0009(a0)
		beq.s   loc_005DB6
		bra.s   loc_005DB0
loc_005DA8:
		btst.b  #$01,$0009(a0)
		bne.s   loc_005DB6
loc_005DB0:
		moveq.l #$F0,d0
		moveq.l #$d0,d1
		moveq.l #$06,d2
loc_005DB6:
		add.w   d1,$0010(a0)
		addi.w  #$0010,$0018(a0)
		move.w  d0,$001C(a0)
		move.b  #$03,$0030(a0)
		move.w  d2,$0008(a0)
		clr.b   $0051(a0)
		cmpi.b  #$01,$0000(a1)
		beq.w   sub_0095CE
		rts
