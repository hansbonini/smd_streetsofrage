; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00A4E8: 00A4E8-00A51C (confirmed: executed in the CDL runs)

sub_00A4E8:
		bset.b  #$02,$0031(a0)
		bne.s   loc_00A508
		bclr.b  #$02,$0001(a0)
		moveq.l #$10,d0
		jsr     sub_0096C0(pc)
		move.b  #$02,$000A(a0)
		move.b  #$0A,$0051(a0)
loc_00A508:
		subq.b  #$01,$0051(a0)
		bne.s   loc_00A51A
		move.b  #$0A,$0051(a0)
		bchg.b  #$01,$0009(a0)
loc_00A51A:
		rts
