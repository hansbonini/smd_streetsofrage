; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017B2C: 017B2C-017B42 (traced: reached by the static sweep)

sub_017B2C:
		move.w  $0014(a1),d0
		sub.w   $0014(a0),d0
		smi.b   $0061(a0)
		bpl.s   loc_017B3C
		neg.w   d0
loc_017B3C:
		move.w  d0,$0052(a0)
		rts
