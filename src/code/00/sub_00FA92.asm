; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00FA92: 00FA92-00FB40 (traced: reached by the static sweep)

sub_00FA92:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00FAA6
		bclr.b  #$02,$0001(a0)
		move.b  #$01,$000A(a0)
loc_00FAA6:
		movea.w $0070(a0),a1
		cmpi.b  #$07,$0076(a1)
		beq.s   loc_00FB1A
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00FB10
		cmpi.b  #$02,$0040(a0)
		bne.s   loc_00FAD2
		movea.w $0072(a0),a1
		cmpi.b  #$2A,$0000(a1)
		bne.s   loc_00FB28
		movea.w $0074(a0),a1
		bra.s   loc_00FAD6
loc_00FAD2:
		movea.w $0070(a0),a1
loc_00FAD6:
		cmpi.b  #$2A,$0000(a1)
		bne.s   loc_00FB28
		jsr     sub_00F93C(pc)
		jsr     sub_009604(pc)
		beq.s   loc_00FB12
		jsr     sub_00F996(pc)
		bne.s   loc_00FB10
		movea.w $0042(a0),a1
		move.w  $0010(a0),d0
		sub.w   $0010(a1),d0
		bpl.s   loc_00FAFE
		neg.w   d0
loc_00FAFE:
		cmpi.w  #$0030,d0
		bcc.s   loc_00FB10
		move.w  #$1000,$0030(a0)
		bset.b  #$06,$0031(a0)
loc_00FB10:
		rts
loc_00FB12:
		move.w  #$0100,$0030(a0)
		rts
loc_00FB1A:
		move.w  #$0800,$0030(a0)
		bset.b  #$03,$0031(a0)
		rts
loc_00FB28:
		jsr     sub_00938C(pc)
		move.b  #$25,$0000(a0)
		move.w  #$0100,$0030(a0)
		move.b  #$00,$0040(a0)
		rts
