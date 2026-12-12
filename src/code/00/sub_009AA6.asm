; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009AA6: 009AA6-009AD6 (confirmed: executed in the CDL runs)

sub_009AA6:
		subq.b  #$01,$0050(a0)
		beq.s   loc_009ABC
		jsr     sub_009F56(pc)
		jsr     sub_00973E(pc)
		beq.s   loc_009AD4
		moveq.l #$a3,d7
		jsr     sub_01069E(pc)
loc_009ABC:
		moveq.l #$04,d0
		jsr     sub_0096C0(pc)
		bchg.b  #$01,$0009(a0)
		move.b  #$02,$000A(a0)
		move.b  #$00,$004A(a0)
loc_009AD4:
		rts
