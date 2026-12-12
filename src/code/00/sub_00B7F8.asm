; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00B7F8: 00B7F8-00B818 (confirmed: executed in the CDL runs)

sub_00B7F8:
		move.l  #$40000003,($00C00004).l
		lea     ($00C00000).l,a1
		moveq.l #$00,d1
		move.w  #$007F,d7
loc_00B80E:
		jsr     sub_010412(pc)
		dbf     d7,loc_00B80E
		rts
