; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_005278: 005278-00529A (confirmed: executed in the CDL runs)

sub_005278:
		cmpi.b  #$01,$0030(a0)
		bne.s   loc_00528E
		bset.b  #$00,($FA4C).w
		bne.s   loc_00528E
		moveq.l #$82,d7
		jsr     sub_0035D6(pc)
loc_00528E:
		subq.b  #$01,$0060(a0)
		bne.s   loc_005298
		addq.b  #$01,$0030(a0)
loc_005298:
		rts
