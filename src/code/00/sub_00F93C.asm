; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00F93C: 00F93C-00F996 (traced: reached by the static sweep)

sub_00F93C:
		move.w  ($E002).w,d0
		addi.w  #$00A0,d0
		movea.w $0042(a0),a1
		move.w  $0014(a1),$0062(a0)
		cmpi.b  #$02,$0040(a0)
		bne.s   loc_00F974
		move.b  #$00,$0077(a0)
		moveq.l #$60,d1
		cmp.w   $0010(a0),d0
		blt.s   loc_00F96C
		neg.w   d1
		move.b  #$01,$0077(a0)
loc_00F96C:
		add.w   d1,d0
		move.w  d0,$0060(a0)
		rts
loc_00F974:
		move.w  #$0080,d1
		tst.b   $0040(a0)
		bne.s   loc_00F982
		move.w  #$00A0,d1
loc_00F982:
		movea.w $0070(a0),a1
		tst.b   $0077(a1)
		beq.s   loc_00F98E
		neg.w   d1
loc_00F98E:
		add.w   d1,d0
		move.w  d0,$0060(a0)
		rts
