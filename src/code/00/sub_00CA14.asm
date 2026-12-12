; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00CA14: 00CA14-00CA26 (confirmed: executed in the CDL runs)

sub_00CA14:
		cmpi.w  #$0080,$0010(a0)
		blt.w   sub_00B20E
		move.w  #$0080,$0010(a0)
		rts
