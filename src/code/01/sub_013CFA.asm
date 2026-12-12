; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013CFA: 013CFA-013D86 (traced: reached by the static sweep)

sub_013CFA:
		moveq.l #$00,d7
		move.b  $005A(a0),d7
		cmp.b   $000A(a0),d7
		beq.s   loc_013D84
		move.b  $000A(a0),$005A(a0)
		move.b  $005A(a0),d7
		btst.l  #$00,d7
		bne.s   loc_013D84
		moveq.l #$01,d0
		jsr     sub_012B0A(pc)
		tst.w   d1
		bmi.s   loc_013D84
		move.b  #$36,$0000(a1)
		move.l  $0010(a0),$0010(a1)
		move.l  $0014(a0),$0014(a1)
		move.l  $0018(a0),$0018(a1)
		lsr.w   #$01,d7
		move.b  d7,$0058(a1)
		btst.b  #$01,$0009(a0)
		beq.s   loc_013D4C
		move.b  #$01,$0059(a1)
loc_013D4C:
		moveq.l #$01,d0
		jsr     sub_012B0A(pc)
		tst.w   d1
		bmi.s   loc_013D84
		move.b  #$37,$0000(a1)
		move.l  $0010(a0),$0010(a1)
		move.l  $0014(a0),$0014(a1)
		move.l  $0018(a0),$0018(a1)
		subq.b  #$07,d7
		neg.b   d7
		move.b  d7,$0058(a1)
		btst.b  #$01,$0009(a0)
		bne.s   loc_013D84
		move.b  #$01,$0059(a1)
loc_013D84:
		rts
