; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0052AE: 0052AE-005324 (confirmed: executed in the CDL runs)

sub_0052AE:
		move.b  ($FC05).w,d1
		cmpa.w  #$B800,a0
		beq.s   loc_0052BC
		move.b  ($FC09).w,d1
loc_0052BC:
		move.b  d1,d2
		andi.b  #$03,d1
		beq.s   loc_0052D0
		bchg.b  #$00,$0063(a0)
		moveq.l #$B9,d7
		jsr     sub_0035D6(pc)
loc_0052D0:
		subq.b  #$01,$0060(a0)
		bne.s   loc_0052E2
		move.b  $0061(a0),$0060(a0)
		bchg.b  #$00,$0062(a0)
loc_0052E2:
		move.w  #$07E7,d0
		tst.b   $0062(a0)
		beq.s   loc_0052F0
		move.w  #$06D7,d0
loc_0052F0:
		movea.l data_005324(pc),a1
		movea.l data_005328(pc),a2
		cmpa.w  #$B800,a0
		beq.s   loc_005306
		movea.l data_00532C(pc),a1
		movea.l data_005330(pc),a2
loc_005306:
		move.w  #$06D7,(a1)
		move.w  #$06D7,(a2)
		tst.b   $0063(a0)
		beq.s   loc_005316
		movea.l a2,a1
loc_005316:
		move.w  d0,(a1)
		andi.b  #$F0,d2
		beq.s   loc_005322
		addq.b  #$01,$0030(a0)
loc_005322:
		rts
