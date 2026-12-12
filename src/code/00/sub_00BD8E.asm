; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BD8E: 00BD8E-00BDAA (traced: reached by the static sweep)

sub_00BD8E:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_00BDA8
		move.w  #$0230,$0054(a0)
		move.b  #$05,$0030(a0)
		jsr     sub_00BE2E(pc)
		jmp     loc_00BE44(pc)
loc_00BDA8:
		rts
