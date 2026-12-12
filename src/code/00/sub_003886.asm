; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_003886: 003886-00389A (confirmed: executed in the CDL runs)

sub_003886:
		cmpi.l  #$000C0000,$0024(a0)
		blt.s   loc_003898
		move.l  #$000C0000,$0024(a0)
loc_003898:
		rts
