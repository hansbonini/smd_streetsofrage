; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014798: 014798-0147B2 (traced: reached by the static sweep)

sub_014798:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_0147AC
		move.b  #$00,$005B(a0)
		move.b  #$03,$0030(a0)
		rts
loc_0147AC:
		jmp     (sub_012ADC).l
