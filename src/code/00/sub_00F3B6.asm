; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00F3B6: 00F3B6-00F410 (traced: reached by the static sweep)

sub_00F3B6:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00F3E2
		jsr     sub_0104D8(pc)
		andi.w  #$0007,d0
		addi.b  #$0A,d0
		move.b  d0,$0050(a0)
		btst.b  #$00,$0050(a0)
		beq.s   loc_00F3E2
		bset.b  #$01,$0031(a0)
		move.b  #$03,$0051(a0)
loc_00F3E2:
		jsr     sub_0092D0(pc)
		beq.s   loc_00F40E
		btst.b  #$01,$0031(a0)
		beq.s   loc_00F402
		subq.b  #$01,$0051(a0)
		bne.s   loc_00F402
		move.b  #$03,$0051(a0)
		bchg.b  #$01,$0009(a0)
loc_00F402:
		subq.b  #$01,$0050(a0)
		bne.s   loc_00F40E
		move.w  #$0F00,$0030(a0)
loc_00F40E:
		rts
