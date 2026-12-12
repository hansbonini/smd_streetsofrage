; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00AC78: 00AC78-00ACA6 (confirmed: executed in the CDL runs)

sub_00AC78:
		move.b  (a2)+,d5
		ext.w   d5
		add.w   d5,d0
		move.b  (a2),d5
		ext.w   d5
		add.w   d5,d0
		move.b  (a3)+,d5
		ext.w   d5
		add.w   d5,d1
		cmp.w   d0,d1
		bgt.s   loc_00ACA2
		move.b  (a2)+,d5
		ext.w   d5
		sub.w   d5,d0
		move.b  (a3)+,d5
		ext.w   d5
		add.w   d5,d1
		cmp.w   d0,d1
		blt.s   loc_00ACA2
		moveq.l #$01,d7
		rts
loc_00ACA2:
		moveq.l #$00,d7
		rts
