; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0021E6: 0021E6-00225C (confirmed: executed in the CDL runs)

sub_0021E6:
		moveq.l #$02,d1
loc_0021E8:
		jsr     sub_0039E8(pc)
		move.b  $0030(a0),d0
		andi.b  #$FE,d0
		cmpi.b  #$44,d0
		bne.s   loc_00222E
		movea.w $005E(a0),a1
		tst.b   $0051(a1)
		beq.s   loc_00222E
		cmpi.b  #$08,$0000(a1)
		beq.s   loc_002214
		cmpi.b  #$0C,$0000(a1)
		bne.s   loc_00222E
loc_002214:
		cmpi.b  #$01,$000A(a0)
		bne.s   loc_00222E
		move.b  #$03,$0051(a1)
		clr.b   $0060(a0)
		moveq.l #$A8,d7
		jsr     sub_0035D6(pc)
		bra.s   loc_002248
loc_00222E:
		cmpi.b  #$01,$000A(a0)
		bne.s   loc_002248
		move.b  $000A(a0),d3
		move.b  $0047(a0),d2
		eor.b   d2,d3
		beq.s   loc_002248
		moveq.l #$a6,d7
		jsr     sub_0035D6(pc)
loc_002248:
		cmp.b   $000A(a0),d1
		bne.s   loc_00225A
		tst.b   $0060(a0)
		beq.w   loc_002CD2
		jmp     sub_002D20(pc)
loc_00225A:
		rts
