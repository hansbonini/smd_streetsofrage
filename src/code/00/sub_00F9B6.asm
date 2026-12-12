; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00F9B6: 00F9B6-00F9F0 (traced: reached by the static sweep)

sub_00F9B6:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00F9D6
		bclr.b  #$02,$0001(a0)
		moveq.l #$00,d0
		jsr     sub_0096C0(pc)
		move.b  #$01,$000A(a0)
		move.b  #$10,$0050(a0)
loc_00F9D6:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00F9EE
		jsr     sub_0092D0(pc)
		beq.s   loc_00F9EE
		subq.b  #$01,$0050(a0)
		bne.s   loc_00F9EE
		move.w  #$0E00,$0030(a0)
loc_00F9EE:
		rts
