; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_073446: 073446-073456 (confirmed: executed in the CDL runs)

sub_073446:
		move.b  (a4)+,$0019(a3)
		move.b  (a4)+,$0018(a3)
		move.w  $0018(a3),$001E(a3)
		rts
