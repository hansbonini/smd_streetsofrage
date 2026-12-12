; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0148BA: 0148BA-014984 (traced: reached by the static sweep)

sub_0148BA:
		bclr.b  #$02,$0037(a0)
		bne.s   loc_0148DC
		subq.w  #$0001,$0054(a0)
		bne.w   loc_014970
		movea.w $005C(a0),a1
		cmpi.b  #$09,$007D(a1)
		beq.s   loc_0148EA
		bset.b  #$01,$0037(a0)
loc_0148DC:
		move.b  #$00,$005B(a0)
		move.b  #$03,$0030(a0)
		rts
loc_0148EA:
		jsr     (sub_00AA22).l
		cmpi.b  #$01,$0000(a1)
		bne.s   loc_0148FE
		move.w  $003E(a0),$005C(a0)
loc_0148FE:
		cmpi.b  #$01,d7
		bne.s   loc_01492A
		cmpi.b  #$05,d7
		beq.s   loc_01493E
		cmpi.b  #$02,d7
		beq.s   loc_01493E
		move.b  #$01,$007C(a1)
		move.b  #$02,$007D(a1)
		move.b  #$00,$005B(a0)
		move.b  #$08,$0030(a0)
		rts
loc_01492A:
		move.b  #$00,$007C(a1)
		move.b  #$00,$005B(a0)
		move.b  #$03,$0030(a0)
		rts
loc_01493E:
		movem.l d7,-(a7)
		move.w  #$FFB2,d7
		jsr     (sub_01069E).l
		movem.l (a7)+,d7
		subq.w  #$0001,$0032(a0)
		move.b  #$00,$007C(a1)
		bset.b  #$01,$0037(a0)
		move.b  #$00,$005B(a0)
		move.b  #$06,$0030(a0)
		jmp     sub_015604(pc)
loc_014970:
		movea.w $005C(a0),a1
		moveq.l #$00,d0
		move.b  $007D(a1),d0
		add.w   d0,d0
		move.w  jtbl_014984(pc,d0.w),d0
		jmp     jtbl_014984(pc,d0.w)
