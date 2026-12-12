; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00686E: 00686E-00688A (confirmed: executed in the CDL runs)

sub_00686E:
		movea.l #SpriteMap_06F0A2,a1
		jsr     sub_006A9E(pc)
		jsr     sub_00B196(pc)
		tst.b   $0050(a0)
		beq.s   loc_006888
		move.b  #$01,$000A(a0)
loc_006888:
		rts
