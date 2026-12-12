; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_003504: 003504-00351E (confirmed: executed in the CDL runs)

sub_003504:
		move.b  $0060(a0),d1
		beq.s   loc_00351C
		clr.b   $0060(a0)
		movea.w $005E(a0),a1
		move.b  #$02,$0051(a1)
		clr.w   $005E(a0)
loc_00351C:
		rts
