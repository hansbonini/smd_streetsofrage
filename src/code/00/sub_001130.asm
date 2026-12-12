; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001130: 001130-00113C (confirmed: executed in the CDL runs)

sub_001130:
		move.w  #$0040,($FB0C).w
		addq.w  #$0002,($FB0E).w
		rts
