; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00AA02: 00AA02-00AA14 (confirmed: executed in the CDL runs)

sub_00AA02:
		move.w  #$0200,$0030(a0)
loc_00AA08:
		moveq.l #$FF,d7
		rts
loc_00AA0C:
		move.w  #$0400,$0030(a0)
		bra.s   loc_00AA08
