; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_003CB6: 003CB6-003CE0 (confirmed: executed in the CDL runs)

sub_003CB6:
		tst.w   d6
		bne.s   loc_003CC8
		movea.w ($FB56).w,a1
		move.l  (a1)+,$0010(a0)
		move.l  (a1)+,$0014(a0)
		bra.s   loc_003CD8
loc_003CC8:
		move.l  $001C(a0),d4
		sub.l   d4,$0010(a0)
		move.l  $0020(a0),d4
		sub.l   d4,$0014(a0)
loc_003CD8:
		clr.l   $001C(a0)
		clr.l   $0020(a0)
