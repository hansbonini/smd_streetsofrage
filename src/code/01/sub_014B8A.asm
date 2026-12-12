; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014B8A: 014B8A-014BCE (traced: reached by the static sweep)

sub_014B8A:
		jsr     sub_0129DE(pc)
		cmpi.b  #$0A,$0030(a0)
		bne.s   loc_014BC6
		tst.w   $0032(a0)
		bgt.s   loc_014BC6
		move.b  #$0C,$0030(a0)
		btst.b  #$00,$0040(a0)
		bne.s   loc_014BC6
		move.l  #$00390001,d0
		jsr     sub_012B0A(pc)
		bmi.s   loc_014BC8
		moveq.l #$00,d0
		btst.b  #$00,$0041(a0)
		beq.s   loc_014BC2
		moveq.l #$01,d0
loc_014BC2:
		bset.b  d0,$0059(a1)
loc_014BC6:
		rts
loc_014BC8:
		jmp     (sub_00949E).l
