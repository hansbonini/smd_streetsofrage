; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00E102: 00E102-00E124 (confirmed: executed in the CDL runs)

sub_00E102:
		moveq.l #$12,d1
		btst.b  #$01,$0009(a0)
		beq.s   loc_00E10E
		moveq.l #$13,d1
loc_00E10E:
		jsr     sub_00AD04(pc)
		beq.s   loc_00E11A
		move.w  #$0A00,$0030(a0)
loc_00E11A:
		rts
loc_00E11C:
		move.w  #$0700,$0030(a0)
		rts
