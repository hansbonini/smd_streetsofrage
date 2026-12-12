; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C1BA: 00C1BA-00C1DA (traced: reached by the static sweep)

sub_00C1BA:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_00C1D8
		moveq.l #$01,d7
		jsr     sub_00C31E(pc)
		move.b  #$01,$0058(a1)
		move.w  #$02E8,$0054(a0)
		move.b  #$02,$0030(a0)
loc_00C1D8:
		rts
