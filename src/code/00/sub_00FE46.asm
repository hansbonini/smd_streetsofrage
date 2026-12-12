; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00FE46: 00FE46-00FED6 (traced: reached by the static sweep)

sub_00FE46:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00FE5C
		move.l  #$FFEA0000,$0024(a0)
		move.b  #$00,$0050(a0)
loc_00FE5C:
		tst.b   $0050(a0)
		bne.s   loc_00FEA0
		jsr     sub_00973E(pc)
		btst.b  #$01,$0031(a0)
		bne.s   loc_00FEA6
		cmpi.w  #$FFEC,$0018(a0)
		bgt.s   loc_00FEA4
		bset.b  #$01,$0031(a0)
		moveq.l #$F0,d0
		neg.l   $0024(a0)
		movea.w $0042(a0),a1
		btst.b  #$01,$0009(a1)
		beq.s   loc_00FE90
		moveq.l #$10,d0
loc_00FE90:
		move.w  $0010(a1),$0010(a0)
		add.w   d0,$0010(a0)
		move.b  #$20,$0050(a0)
loc_00FEA0:
		subq.b  #$01,$0050(a0)
loc_00FEA4:
		rts
loc_00FEA6:
		movea.w $0042(a0),a1
		move.w  $0018(a1),d0
		addi.w  #$FFC0,d0
		cmp.w   $0018(a0),d0
		bgt.s   loc_00FEA4
		move.b  $0009(a1),d0
		bclr.l  #$01,d0
		cmpi.b  #$14,d0
		bne.s   loc_00FECE
		move.w  #$0400,$0030(a0)
		rts
loc_00FECE:
		move.w  #$0300,$0030(a0)
		rts
