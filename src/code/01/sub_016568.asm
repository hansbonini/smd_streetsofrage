; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_016568: 016568-01659A (traced: reached by the static sweep)

sub_016568:
		tst.b   $005D(a0)
		bne.s   loc_016582
		btst.b  #$06,($FA05).w
		beq.s   loc_016532
		move.w  #$0040,($FB0C).w
		move.b  #$01,($FA71).w
loc_016582:
		jsr     sub_017F9C(pc)
		jmp     loc_0171F6(pc)
loc_01658A:
		btst.b  #$01,$0062(a0)
		beq.s   loc_016598
		bclr.b  #$00,$0001(a0)
loc_016598:
		rts
