; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012FD8: 012FD8-01300C (traced: reached by the static sweep)

sub_012FD8:
		tst.b   $0058(a0)
		beq.s   loc_01300A
		move.l  #$FFFFF800,$001C(a0)
		move.l  #$0000A000,$0020(a0)
		move.l  #$FFF90000,$0024(a0)
		move.l  #$0000C000,$0062(a0)
		move.b  #$02,$0030(a0)
		jmp     (sub_00B20E).l
loc_01300A:
		rts
