; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_07348C: 07348C-0734AE (confirmed: executed in the CDL runs)

sub_07348C:
		moveq.l #$00,d0
		move.b  $000C(a3),d0
		subq.b  #$01,$00(a3,d0.w)
		beq.s   loc_0734A6
		addq.w  #$0002,a4
		movea.l a4,a0
		jsr     sub_07347E(pc)
		suba.w  d1,a0
		movea.l a0,a4
		rts
loc_0734A6:
		addq.b  #$01,$000C(a3)
		addq.w  #$0004,a4
		rts
