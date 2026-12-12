; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018C4A: 018C4A-018C70 (confirmed: executed in the CDL runs)

sub_018C4A:
		jsr     sub_019570(pc)
		jsr     sub_0192A4(pc)
		jsr     sub_019282(pc)
		jsr     sub_018F5C(pc)
		tst.b   ($FA56).w
		beq.s   loc_018C68
		move.l  #$FFFC0000,$000A(a1)
loc_018C68:
		jsr     sub_019074(pc)
		jmp     sub_0190E0(pc)
