; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00F7C0: 00F7C0-00F7D0 (traced: reached by the static sweep)

sub_00F7C0:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00F7C8
		rts
loc_00F7C8:
		clr.b   $0052(a0)
		moveq.l #$FF,d7
		rts
