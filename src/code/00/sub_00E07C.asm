; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00E07C: 00E07C-00E0EC (confirmed: executed in the CDL runs)

sub_00E07C:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00E0A2
		jsr     sub_0092AC(pc)
		bne.s   loc_00E0E2
		moveq.l #$00,d0
		jsr     sub_0096C0(pc)
		move.b  #$01,$000A(a0)
		move.b  #$10,$0050(a0)
		bclr.b  #$02,$0001(a0)
loc_00E0A2:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00E0E2
		bsr.s   sub_00E0EC
		bne.s   loc_00E0E2
		jsr     sub_0092D0(pc)
		beq.s   loc_00E0E2
		subq.b  #$01,$0050(a0)
		bne.s   loc_00E0E2
		movea.w $0042(a0),a1
		move.w  $0014(a0),d0
		move.w  $0014(a1),d1
		addi.w  #$0010,d0
		subi.w  #$0010,d1
		cmp.w   d0,d1
		bgt.s   loc_00E0DC
		subi.w  #$0020,d0
		addi.w  #$0020,d1
		cmp.w   d0,d1
		bgt.s   loc_00E0E4
loc_00E0DC:
		move.w  #$0100,$0030(a0)
loc_00E0E2:
		rts
loc_00E0E4:
		move.w  #$0900,$0030(a0)
		rts
