; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012ADC: 012ADC-012AEA (confirmed: executed in the CDL runs)

sub_012ADC:
		move.w  $005E(a0),d0
		add.w   d0,$0010(a0)
		neg.w   $005E(a0)
		rts
