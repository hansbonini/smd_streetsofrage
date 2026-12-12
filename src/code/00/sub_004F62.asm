; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_004F62: 004F62-004F72 (confirmed: executed in the CDL runs)

sub_004F62:
		bset.b  #$01,$004B(a0)
		bne.s   loc_004F70
		move.b  #$30,$0049(a0)
loc_004F70:
		rts
