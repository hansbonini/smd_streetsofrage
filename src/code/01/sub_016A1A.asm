; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_016A1A: 016A1A-016A60 (traced: reached by the static sweep)

sub_016A1A:
		move.b  ($FA53).w,d1
		bne.s   loc_016A22
loc_016A20:
		rts
loc_016A22:
		moveq.l #$00,d2
		move.b  $005D(a0),d2
		bne.s   loc_016A30
		clr.b   ($FA53).w
		bra.s   loc_016A36
loc_016A30:
		subq.b  #$01,d2
		bclr.b  d2,($FA53).w
loc_016A36:
		move.b  $0030(a0),d1
		beq.s   loc_016A20
		cmpi.b  #$03,d1
		bcs.s   loc_016A48
		cmpi.b  #$09,d1
		bls.s   loc_016A20
loc_016A48:
		addq.w  #$0004,a7
		bclr.b  #$01,$0009(a0)
		cmpi.w  #$0007,($FF02).w
		beq.s   loc_016A84
		bset.b  #$01,$0009(a0)
		bra.s   loc_016A84
