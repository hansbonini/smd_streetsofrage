; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00808C: 00808C-0080AE (confirmed: executed in the CDL runs)

sub_00808C:
		lea     ($00C00004).l,a2
		lea     -$0004(a2),a3
		move.l  #$00800000,d5
loc_00809C:
		move.l  d0,(a2)
		move.w  d1,d3
loc_0080A0:
		move.w  d4,(a3)
		dbf     d3,loc_0080A0
		add.l   d5,d0
		dbf     d2,loc_00809C
		rts
