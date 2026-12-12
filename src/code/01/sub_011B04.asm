; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011B04: 011B04-011B12 (confirmed: executed in the CDL runs)

sub_011B04:
		move.w  #$0040,($FB0C).w
		move.w  #$0014,($FF00).w
		rts
