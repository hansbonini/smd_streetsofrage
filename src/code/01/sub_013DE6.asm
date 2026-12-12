; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013DE6: 013DE6-013E0C (traced: reached by the static sweep)

sub_013DE6:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_013DFA
		move.w  #$0006,$0054(a0)
		move.b  #$02,$005B(a0)
		rts
loc_013DFA:
		move.l  $005E(a0),d0
		add.l   d0,$001C(a0)
		jsr     sub_013ED8(pc)
		jmp     (sub_00B20E).l
