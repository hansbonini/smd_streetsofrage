; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014A34: 014A34-014A48 (traced: reached by the static sweep)

sub_014A34:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_014A42
		move.b  #$00,$005B(a0)
		rts
loc_014A42:
		jmp     (sub_012ADC).l
