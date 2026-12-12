; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_072BC8: 072BC8-072BD4 (confirmed: executed in the CDL runs)

sub_072BC8:
		move.l  a4,$0004(a3)
		btst.b  #$05,(a3)
		bne.w   loc_072BFC
