; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_019646: 019646-019656 (confirmed: executed in the CDL runs)

sub_019646:
		jsr     (sub_007EBE).l
		bne.s   loc_019654
		move.b  #$48,$0000(a6)
loc_019654:
		rts
