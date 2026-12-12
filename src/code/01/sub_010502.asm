; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_010502: 010502-010514 (confirmed: executed in the CDL runs)

sub_010502:
		move.b  #$01,($FA00).w
		move.w  #$2500,sr
loc_01050C:
		tst.b   ($FA00).w
		bne.s   loc_01050C
		rts
