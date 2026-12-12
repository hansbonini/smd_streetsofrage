; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013598: 013598-01362A (traced: reached by the static sweep)

sub_013598:
		movea.w $005C(a0),a1
		cmpi.b  #$09,$007D(a1)
		beq.s   loc_0135BE
		subq.w  #$0001,$0054(a0)
		bne.s   loc_0135BE
		bset.b  #$01,$0037(a0)
		move.b  #$00,$005B(a0)
		move.b  #$05,$0030(a0)
		rts
loc_0135BE:
		jsr     (sub_00AA22).l
		beq.s   loc_013616
		cmpi.b  #$05,d7
		beq.s   loc_0135E4
		cmpi.b  #$02,d7
		beq.s   loc_0135E4
		cmpi.b  #$03,d7
		bne.s   loc_013616
		cmpa.w  $005C(a0),a1
		beq.s   loc_013616
		clr.l   $007C(a1)
		bra.s   loc_013616
loc_0135E4:
		movem.l d7,-(a7)
		move.w  #$FFB2,d7
		jsr     (sub_01069E).l
		movem.l (a7)+,d7
		subq.w  #$0001,$0032(a0)
		move.b  #$00,$007C(a1)
		bset.b  #$01,$0037(a0)
		move.b  #$00,$005B(a0)
		move.b  #$09,$0030(a0)
		jmp     sub_013FB4(pc)
loc_013616:
		movea.w $005C(a0),a1
		moveq.l #$00,d0
		move.b  $007D(a1),d0
		add.w   d0,d0
		move.w  jtbl_01362A(pc,d0.w),d0
		jmp     jtbl_01362A(pc,d0.w)
