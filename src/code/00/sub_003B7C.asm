; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_003B7C: 003B7C-003B88 (confirmed: executed in the CDL runs)

sub_003B7C:
		move.l  $0020(a0),d4
		sub.l   d4,$0014(a0)
		clr.l   $0020(a0)
