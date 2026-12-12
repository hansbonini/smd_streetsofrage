; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007F18: 007F18-007F24 (confirmed: executed in the CDL runs)

sub_007F18:
		move.l  #$40000003,($00C00004).l
		bra.s   loc_007F3A
