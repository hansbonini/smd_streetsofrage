; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00CA6A: 00CA6A-00CA7C (confirmed: executed in the CDL runs)

sub_00CA6A:
		cmpi.w  #$00C8,$0010(a0)
		bgt.w   sub_00B20E
		move.w  #$00C8,$0010(a0)
		rts
