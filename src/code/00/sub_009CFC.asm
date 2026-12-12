; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009CFC: 009CFC-009D16 (confirmed: executed in the CDL runs)

sub_009CFC:
		bset.b  #$01,$0031(a0)
		move.b  #$02,$000A(a0)
		move.b  #$00,$004A(a0)
		move.b  #$18,$0050(a0)
		rts
