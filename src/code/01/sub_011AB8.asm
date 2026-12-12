; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011AB8: 011AB8-011AC4 (confirmed: executed in the CDL runs)

sub_011AB8:
		subq.w  #$0001,($FB4A).w
		bne.s   loc_011AC2
		addq.w  #$0002,($FB48).w
loc_011AC2:
		rts
