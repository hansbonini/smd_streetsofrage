; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014204: 014204-014214 (traced: reached by the static sweep)

sub_014204:
		jsr     (sub_014214).l
		tst.w   d7
		bne.s   loc_014210
		rts
loc_014210:
		jmp     sub_012B02(pc)
