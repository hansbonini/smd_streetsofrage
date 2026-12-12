; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0034EA: 0034EA-003504 (confirmed: executed in the CDL runs)

sub_0034EA:
		moveq.l #$78,d0
loc_0034EC:
		jsr     sub_003504(pc)
		jsr     sub_002EE8(pc)
		jsr     sub_00357C(pc)
		move.w  $007E(a0),$004C(a0)
		clr.l   $0024(a0)
		rts
