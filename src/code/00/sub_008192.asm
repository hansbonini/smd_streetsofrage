; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_008192: 008192-0081A4 (confirmed: executed in the CDL runs)

sub_008192:
		movem.l d0-d7/a0-a1/a3-a5,-(a7)
		lea     (sub_008254).l,a3
		lea     ($00C00000).l,a4
		bra.s   loc_0081AE
