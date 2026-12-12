; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01510E: 01510E-01512E (traced: reached by the static sweep)

sub_01510E:
		subq.w  #$0001,$0054(a0)
		beq.s   loc_01511A
		jmp     (sub_00B20E).l
loc_01511A:
		bclr.b  #$02,$0037(a0)
		move.b  #$00,$005B(a0)
		move.b  #$0A,$0030(a0)
		rts
