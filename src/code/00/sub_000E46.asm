; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_000E46: 000E46-000E5C (confirmed: executed in the CDL runs)

sub_000E46:
		lea     ($B900).w,a1
		moveq.l #$1F,d3
loc_000E4C:
		tst.b   $0000(a1)
		beq.s   loc_000E5A
		lea     $0080(a1),a1
		dbf     d3,loc_000E4C
loc_000E5A:
		rts
