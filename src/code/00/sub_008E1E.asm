; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_008E1E: 008E1E-008E2C (traced: reached by the static sweep)

sub_008E1E:
		jsr     sub_010576(pc)
		bne.s   loc_008E2A
		move.w  #$0000,($FF00).w
loc_008E2A:
		rts
