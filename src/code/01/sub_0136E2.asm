; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0136E2: 0136E2-0136F6 (traced: reached by the static sweep)

sub_0136E2:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_0136F0
		move.b  #$00,$005B(a0)
		rts
loc_0136F0:
		jmp     (sub_012ADC).l
