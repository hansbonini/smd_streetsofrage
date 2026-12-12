; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014E00: 014E00-014E14 (traced: reached by the static sweep)

sub_014E00:
		move.w  #$225C,$000E(a0)
		movea.w $0050(a0),a1
		andi.b  #$FE,$0001(a1)
		jmp     sub_014E5E(pc)
