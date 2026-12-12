; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009494: 009494-00949E (confirmed: executed in the CDL runs)

sub_009494:
		move.b  #$03,($FA53).w
		moveq.l #$01,d1
		bra.s   loc_0094C0
