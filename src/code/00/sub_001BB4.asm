; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001BB4: 001BB4-001BC2 (confirmed: executed in the CDL runs)

sub_001BB4:
		subq.w  #$0001,$005E(a0)
		bne.s   loc_001BC0
		move.b  #$02,$0030(a0)
loc_001BC0:
		rts
