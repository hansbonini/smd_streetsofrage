; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_010526: 010526-010534 (confirmed: executed in the CDL runs)

sub_010526:
		move.w  #$FF00,($FC04).w
		move.w  #$FF00,($FC08).w
		rts
