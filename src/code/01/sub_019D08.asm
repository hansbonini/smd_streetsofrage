; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_019D08: 019D08-019D16 (confirmed: executed in the CDL runs)

sub_019D08:
		move.b  #$04,($FA55).w
		move.w  #$0238,($FB50).w
		rts
