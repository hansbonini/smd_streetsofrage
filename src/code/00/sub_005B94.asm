; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_005B94: 005B94-005BA4 (confirmed: executed in the CDL runs)

sub_005B94:
		cmpi.b  #$02,$000A(a0)
		bcs.s   loc_005BA2
		bclr.b  #$02,$0001(a0)
loc_005BA2:
		rts
