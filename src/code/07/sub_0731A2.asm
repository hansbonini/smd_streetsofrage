; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0731A2: 0731A2-0731BA (confirmed: executed in the CDL runs)

sub_0731A2:
		lea     ($00C00011).l,a0
		move.b  #$9F,(a0)
		move.b  #$BF,(a0)
		move.b  #$DF,(a0)
		move.b  #$FF,(a0)
		rts
