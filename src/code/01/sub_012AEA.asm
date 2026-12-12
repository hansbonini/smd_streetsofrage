; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012AEA: 012AEA-012B02 (confirmed: executed in the CDL runs)

sub_012AEA:
		movea.w $003E(a0),a1
		move.l  $0010(a1),$0010(a0)
		move.l  $0014(a1),$0014(a0)
		move.l  $0018(a1),$0018(a0)
		rts
