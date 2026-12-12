; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014308: 014308-014320 (traced: reached by the static sweep)

sub_014308:
		jsr     (sub_014214).l
		tst.w   d7
		bne.s   loc_014314
		rts
loc_014314:
		jmp     sub_012B02(pc)
loc_014318:
		lea     jtbl_014320(pc),a1
		jmp     sub_012B3C(pc)
