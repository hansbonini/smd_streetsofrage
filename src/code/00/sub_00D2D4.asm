; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D2D4: 00D2D4-00D2E2 (confirmed: executed in the CDL runs)

sub_00D2D4:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_00D2E0
		move.b  #$02,$0030(a0)
loc_00D2E0:
		rts
