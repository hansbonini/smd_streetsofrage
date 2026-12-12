; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00F2AC: 00F2AC-00F2BC (confirmed: executed in the CDL runs)

sub_00F2AC:
		clr.b   $0052(a0)
		move.b  #$11,$0030(a0)
		jmp     (sub_00991A).l
