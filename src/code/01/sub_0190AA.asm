; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0190AA: 0190AA-0190E0 (confirmed: executed in the CDL runs)

sub_0190AA:
		move.l  $0016(a1),d0
		move.l  $0026(a1),d1
		move.l  $0022(a1),d2
		move.l  $000E(a1),$0012(a1)
		add.l   d0,$000E(a1)
		cmp.l   $000E(a1),d1
		bge.s   loc_0190CC
		cmp.l   $000E(a1),d2
		bgt.s   loc_0190D2
loc_0190CC:
		move.l  $0012(a1),$000E(a1)
loc_0190D2:
		andi.w  #$3FFF,$0002(a1)
		andi.w  #$3FFF,$0006(a1)
		rts
