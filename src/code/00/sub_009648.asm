; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009648: 009648-009654 (confirmed: executed in the CDL runs)

sub_009648:
		movea.w $0042(a0),a1
		move.w  $0014(a1),$0062(a0)
		bra.s   loc_009682
