; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C076: 00C076-00C088 (traced: reached by the static sweep)

sub_00C076:
		tst.b   $0037(a0)
		beq.s   loc_00C086
		move.b  #$06,$0030(a0)
		jmp     loc_00C0BC(pc)
loc_00C086:
		rts
