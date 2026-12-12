; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01292E: 01292E-01296A (traced: reached by the static sweep)

sub_01292E:
		cmpi.l  #$00000000,$0024(a0)
		bgt.s   loc_01294E
		move.l  $005E(a0),d0
		add.l   d0,$001C(a0)
		move.l  $0062(a0),d0
		add.l   d0,$0024(a0)
		jmp     (sub_00B20E).l
loc_01294E:
		move.l  #$00000000,$0024(a0)
		move.l  #$0000C000,$0062(a0)
		addq.b  #$01,$000A(a0)
		move.b  #$02,$005B(a0)
		rts
