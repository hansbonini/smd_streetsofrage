; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_073466: 073466-07347E (confirmed: executed in the CDL runs)

sub_073466:
		movea.l a4,a0
		jsr     sub_07347E(pc)
		adda.l  d1,a0
		subq.b  #$01,$000C(a3)
		moveq.l #$00,d0
		move.b  $000C(a3),d0
		move.b  (a0),$00(a3,d0.w)
		rts
