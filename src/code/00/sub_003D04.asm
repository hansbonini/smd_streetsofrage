; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_003D04: 003D04-003D12 (confirmed: executed in the CDL runs)

sub_003D04:
		move.l  $0024(a0),d4
		sub.l   d4,$0018(a0)
		clr.l   $0024(a0)
		rts
