; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014608: 014608-014648 (traced: reached by the static sweep)

sub_014608:
		jsr     sub_0154E0(pc)
		tst.w   d7
		beq.s   loc_014612
		rts
loc_014612:
		jsr     sub_01566E(pc)
		move.l  #$00100018,d0
		jsr     sub_012A78(pc)
		btst.l  #$00,d7
		beq.s   loc_01462A
		jmp     loc_01564A(pc)
loc_01462A:
		andi.b  #$FB,$0001(a0)
		movea.w $0050(a0),a1
		andi.b  #$FB,$0001(a1)
		move.w  #$0004,$0054(a0)
		move.b  #$02,$0030(a0)
		rts
