; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006E0E: 006E0E-006E2A (confirmed: executed in the CDL runs)

sub_006E0E:
		tst.b   $0040(a0)
		beq.s   loc_006E20
		tst.b   ($FA54).w
		beq.s   loc_006E22
		ori.b   #$04,$0001(a0)
loc_006E20:
		rts
loc_006E22:
		andi.b  #$FB,$0001(a0)
		rts
