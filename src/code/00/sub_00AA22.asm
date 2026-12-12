; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00AA22: 00AA22-00AA34 (confirmed: executed in the CDL runs)

sub_00AA22:
		bsr.s   sub_00AA34
		beq.s   loc_00AA32
		move.w  a1,$003E(a0)
		move.w  a0,$007E(a1)
		move.b  d7,$007C(a1)
loc_00AA32:
		rts
