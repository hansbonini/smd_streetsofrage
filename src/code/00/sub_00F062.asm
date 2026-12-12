; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00F062: 00F062-00F078 (confirmed: executed in the CDL runs)

sub_00F062:
		move.b  #$0B,$0030(a0)
		btst.b  #$04,$0040(a0)
		bne.s   loc_00F072
		rts
loc_00F072:
		move.b  #$0C,$0030(a0)
