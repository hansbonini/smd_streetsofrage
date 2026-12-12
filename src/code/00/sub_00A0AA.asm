; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00A0AA: 00A0AA-00A0B8 (confirmed: executed in the CDL runs)

sub_00A0AA:
		move.w  #$0100,$0030(a0)
		move.b  #$00,$004B(a0)
		rts
