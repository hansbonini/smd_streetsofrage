; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_073456: 073456-073466 (confirmed: executed in the CDL runs)

sub_073456:
		move.b  (a4)+,$001A(a3)
		move.b  $001A(a3),d0
		lsr.b   #$01,d0
		move.b  d0,$0020(a3)
		rts
