; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01342A: 01342A-01344A (traced: reached by the static sweep)

sub_01342A:
		subq.w  #$0001,$0054(a0)
		beq.s   loc_013436
		jmp     (sub_00B20E).l
loc_013436:
		bclr.b  #$02,$0037(a0)
		move.b  #$01,$005B(a0)
		move.b  #$00,$0030(a0)
		rts
