; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00A164: 00A164-00A1DC (confirmed: executed in the CDL runs)

sub_00A164:
		cmp.b   $004B(a0),d1
		beq.s   loc_00A196
		move.b  d1,$004B(a0)
		moveq.l #$B2,d7
		jsr     sub_01069E(pc)
		moveq.l #$00,d0
		move.b  $0034(a1),d0
		sub.w   d0,$0032(a0)
		bmi.s   loc_00A1CE
		move.b  #$0A,$0050(a0)
		clr.b   $0051(a0)
		moveq.l #$08,d0
		jsr     sub_00969E(pc)
		move.b  #$02,$000A(a0)
loc_00A196:
		movea.w $003E(a0),a1
		moveq.l #$E0,d3
		btst.b  #$01,$0009(a1)
		bne.s   loc_00A1A6
		neg.w   d3
loc_00A1A6:
		add.w   $0010(a1),d3
		move.w  d3,$0010(a0)
		tst.b   $0051(a0)
		bne.s   loc_00A1CC
		bchg.b  #$00,$000A(a0)
		subq.b  #$01,$0050(a0)
		bne.s   loc_00A1CC
		move.b  #$01,$0051(a0)
		moveq.l #$10,d0
		jmp     sub_00969E(pc)
loc_00A1CC:
		rts
loc_00A1CE:
		bset.b  #$01,$0037(a0)
		move.w  #$0300,$0030(a0)
		rts
