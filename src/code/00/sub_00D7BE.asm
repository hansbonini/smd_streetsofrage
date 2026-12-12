; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D7BE: 00D7BE-00D856 (confirmed: executed in the CDL runs)

sub_00D7BE:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00D7D6
		move.b  #$18,$0050(a0)
		bclr.b  #$02,$0001(a0)
		jsr     sub_009E4C(pc)
loc_00D7D6:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00D830
		jsr     sub_0092D0(pc)
		beq.s   loc_00D830
		subq.b  #$01,$0050(a0)
		bne.s   loc_00D830
		cmpi.b  #$01,$0040(a0)
		beq.w   loc_00D84E
		movea.w $0042(a0),a1
		move.w  $0014(a0),d0
		move.w  $0014(a1),d1
		addq.w  #$0008,d0
		subq.w  #$0008,d1
		cmp.w   d0,d1
		bgt.s   loc_00D826
		subi.w  #$0010,d0
		addi.w  #$0010,d1
		cmp.w   d0,d1
		blt.s   loc_00D826
		move.w  $0010(a0),d0
		sub.w   $0010(a1),d0
		bpl.s   loc_00D81E
		neg.w   d0
loc_00D81E:
		cmpi.w  #$0060,d0
		blt.s   loc_00D832
		bra.s   loc_00D840
loc_00D826:
		neg.w   $0068(a0)
		move.w  #$0700,$0030(a0)
loc_00D830:
		rts
loc_00D832:
		jsr     sub_0092AC(pc)
		bne.s   loc_00D830
		move.w  #$0900,$0030(a0)
		rts
loc_00D840:
		jsr     sub_0092AC(pc)
		bne.s   loc_00D830
		move.w  #$0A00,$0030(a0)
		rts
loc_00D84E:
		move.w  #$0100,$0030(a0)
		rts
