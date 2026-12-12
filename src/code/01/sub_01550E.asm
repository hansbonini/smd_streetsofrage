; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01550E: 01550E-015560 (traced: reached by the static sweep)

sub_01550E:
		cmpi.b  #$03,$0030(a0)
		beq.s   loc_01554E
		cmpi.b  #$0B,$0030(a0)
		beq.s   loc_015558
		cmpi.b  #$07,$0030(a0)
		bne.s   loc_01552E
		move.b  #$01,$007D(a1)
		rts
loc_01552E:
		bclr.b  #$02,$0037(a0)
		move.b  #$00,$005B(a0)
		move.b  #$08,$0030(a0)
		move.b  #$01,$007C(a1)
		move.b  #$02,$007D(a1)
		rts
loc_01554E:
		moveq.l #$00,d7
		move.b  #$00,$007C(a1)
		rts
loc_015558:
		move.b  #$00,$007C(a1)
		rts
