; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00E8B8: 00E8B8-00E8F0 (confirmed: executed in the CDL runs)

sub_00E8B8:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00E8CC
		moveq.l #$00,d0
		jsr     sub_0096C0(pc)
		bclr.b  #$02,$0001(a0)
loc_00E8CC:
		movea.w $0042(a0),a1
		move.b  $0030(a1),d0
		andi.b  #$FE,d0
		cmpi.b  #$5C,d0
		bne.s   loc_00E8E8
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00E8EE
		jmp     sub_009E4C(pc)
loc_00E8E8:
		move.w  #$0100,$0030(a0)
loc_00E8EE:
		rts
