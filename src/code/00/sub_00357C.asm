; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00357C: 00357C-00358C (confirmed: executed in the CDL runs)

sub_00357C:
		tst.w   $004C(a0)
		beq.s   loc_003586
		clr.w   $004C(a0)
loc_003586:
		clr.b   $0040(a0)
		rts
