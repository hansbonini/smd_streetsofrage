; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00E0EC: 00E0EC-00E102 (confirmed: executed in the CDL runs)

sub_00E0EC:
		movea.w $0042(a0),a1
		move.w  $0010(a1),d0
		sub.w   $0010(a0),d0
		bpl.s   loc_00E0FC
		neg.w   d0
loc_00E0FC:
		cmpi.w  #$0030,d0
		blt.s   loc_00E11C
