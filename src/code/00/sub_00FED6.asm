; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00FED6: 00FED6-00FEE4 (traced: reached by the static sweep)

sub_00FED6:
		jsr     sub_0100A4(pc)
		jsr     sub_00973E(pc)
		bne.w   loc_009E3E
		rts
