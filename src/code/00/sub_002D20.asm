; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002D20: 002D20-002D6C (confirmed: executed in the CDL runs)

sub_002D20:
		jsr     sub_003266(pc)
		bne.s   loc_002D38
		jsr     sub_00322A(pc)
		bne.s   loc_002D38
		jsr     sub_003010(pc)
		bne.s   loc_002D38
		jsr     sub_003084(pc)
		beq.s   loc_002D3A
loc_002D38:
		rts
loc_002D3A:
		movea.w $005E(a0),a2
		cmpi.b  #$04,$0030(a2)
		bne.s   loc_002D62
		movea.w $0052(a2),a1
		cmpa.w  a1,a0
		bne.s   loc_002D62
		moveq.l #$00,d0
		move.b  $0054(a0),d0
		andi.b  #$0F,d0
		add.w   d0,d0
		move.w  jtbl_002D6C(pc,d0.w),d0
		jmp     jtbl_002D6C(pc,d0.w)
loc_002D62:
		clr.b   $0060(a0)
		clr.w   $005E(a0)
		bra.s   loc_002CEC
