; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_005B16: 005B16-005B22 (confirmed: executed in the CDL runs)

sub_005B16:
		movea.w $0050(a0),a1
		move.w  $0010(a1),$0010(a0)
		rts
