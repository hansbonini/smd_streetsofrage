; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C9BE: 00C9BE-00C9D0 (confirmed: executed in the CDL runs)

sub_00C9BE:
		cmpi.w  #$00C8,$0018(a0)
		bgt.w   sub_00B20E
		move.w  #$00C8,$0018(a0)
		rts
