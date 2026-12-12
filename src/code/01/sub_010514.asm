; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_010514: 010514-010526 (confirmed: executed in the CDL runs)

sub_010514:
		move.b  #$02,($FA00).w
		move.w  #$2500,sr
loc_01051E:
		tst.b   ($FA00).w
		bne.s   loc_01051E
		rts
