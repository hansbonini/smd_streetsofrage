; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BAE6: 00BAE6-00BAEE (confirmed: executed in the CDL runs)

sub_00BAE6:
		move.b  #$02,$0058(a0)
		bra.s   loc_00BAC2
