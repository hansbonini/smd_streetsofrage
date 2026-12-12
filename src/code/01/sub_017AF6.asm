; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017AF6: 017AF6-017B0C (traced: reached by the static sweep)

sub_017AF6:
		move.w  $0010(a1),d0
		sub.w   $0010(a0),d0
		smi.b   $0060(a0)
		bpl.s   loc_017B06
		neg.w   d0
loc_017B06:
		move.w  d0,$0050(a0)
		bra.s   sub_017B2C
