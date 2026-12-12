; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BACC: 00BACC-00BAD2 (confirmed: executed in the CDL runs)

sub_00BACC:
		move.w  $005A(a0),d1
		bra.s   loc_00BAB4
