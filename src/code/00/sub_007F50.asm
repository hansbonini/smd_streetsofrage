; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007F50: 007F50-007F6C (confirmed: executed in the CDL runs)

sub_007F50:
		moveq.l #$40,d0
		move.b  d0,($00A10009).l
		move.b  d0,($00A1000B).l
		move.b  d0,($00A1000D).l
		move.b  #$C0,($00A10003).l
