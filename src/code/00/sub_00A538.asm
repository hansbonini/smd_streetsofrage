; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00A538: 00A538-00A56C (confirmed: executed in the CDL runs)

sub_00A538:
		bset.b  #$02,$0031(a0)
		bne.s   loc_00A558
		bset.b  #$02,$0001(a0)
		moveq.l #$00,d0
		jsr     sub_0096C0(pc)
		move.w  #$0303,$000C(a0)
		move.b  #$08,$0051(a0)
loc_00A558:
		subq.b  #$01,$0051(a0)
		bne.s   loc_00A56A
		move.b  #$08,$0051(a0)
		bchg.b  #$01,$0009(a0)
loc_00A56A:
		rts
