; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BDF4: 00BDF4-00BE10 (traced: reached by the static sweep)

sub_00BDF4:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_00BE0E
		jsr     sub_00BE2E(pc)
		move.b  #$00,$0058(a0)
		move.b  #$08,$0030(a0)
		jmp     loc_00BE74(pc)
loc_00BE0E:
		rts
