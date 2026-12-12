; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00A08A: 00A08A-00A0AA (confirmed: executed in the CDL runs)

sub_00A08A:
		cmp.b   $004B(a0),d1
		beq.s   loc_00A0A6
		move.b  d1,$004B(a0)
		andi.b  #$02,$0009(a0)
		ori.b   #$10,$0009(a0)
		move.b  #$02,$000A(a0)
loc_00A0A6:
		jmp     sub_0092C8(pc)
