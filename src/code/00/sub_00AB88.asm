; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00AB88: 00AB88-00ABA4 (confirmed: executed in the CDL runs)

sub_00AB88:
		move.b  (a3)+,d5
		ext.w   d5
		add.w   d5,d1
		cmp.w   (a2),d1
		bgt.s   loc_00ABA0
		move.b  (a3)+,d5
		ext.w   d5
		add.w   d5,d1
		cmp.w   -(a2),d1
		blt.s   loc_00ABA0
		moveq.l #$01,d7
		rts
loc_00ABA0:
		moveq.l #$00,d7
		rts
