; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00AA14: 00AA14-00AA20 (confirmed: executed in the CDL runs)

sub_00AA14:
		move.b  $007D(a1),d5
		clr.b   $007D(a1)
		moveq.l #$01,d7
		rts
