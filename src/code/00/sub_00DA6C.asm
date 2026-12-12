; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00DA6C: 00DA6C-00DA98 (confirmed: executed in the CDL runs)

sub_00DA6C:
		movea.w $0042(a0),a1
		move.w  $0010(a0),d0
		cmp.w   $0010(a1),d0
		bgt.s   loc_00DA86
		btst.b  #$01,$0009(a1)
		bne.s   loc_00DA90
		jmp     loc_00DA94(pc)
loc_00DA86:
		btst.b  #$01,$0009(a1)
		bne.w   loc_00DA94
loc_00DA90:
		moveq.l #$00,d7
		rts
loc_00DA94:
		moveq.l #$01,d7
		rts
