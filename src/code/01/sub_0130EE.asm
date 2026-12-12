; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0130EE: 0130EE-01314C (traced: reached by the static sweep)

sub_0130EE:
		jsr     (sub_0097CE).l
		bne.s   loc_013104
		jsr     (sub_0104D8).l
		andi.b  #$01,d0
		beq.s   loc_013130
		bra.s   loc_01313E
loc_013104:
		move.l  #$00100050,d0
		jsr     sub_012A78(pc)
		cmpi.w  #$0080,d0
		bcs.s   loc_013130
		subq.w  #$0001,$0054(a0)
		beq.s   loc_013122
		jsr     sub_013ED8(pc)
		jmp     sub_014048(pc)
loc_013122:
		move.b  #$00,$005B(a0)
		move.b  #$07,$0030(a0)
		rts
loc_013130:
		move.b  #$00,$005B(a0)
		move.b  #$06,$0030(a0)
		rts
loc_01313E:
		move.b  #$00,$005B(a0)
		move.b  #$04,$0030(a0)
		rts
