; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00F544: 00F544-00F55E (traced: reached by the static sweep)

sub_00F544:
		jsr     (sub_000E46).l
		bne.s   loc_00F55C
		move.b  #$28,$0000(a1)
		move.w  a0,$0042(a1)
		move.w  #$0500,$0030(a1)
loc_00F55C:
		rts
