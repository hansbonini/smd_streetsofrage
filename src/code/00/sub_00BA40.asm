; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BA40: 00BA40-00BA5C (confirmed: executed in the CDL runs)

sub_00BA40:
		lea     ($00FF5E02).l,a1
loc_00BA46:
		lsl.w   #$02,d1
		adda.w  d1,a1
		move.w  #$0000,d1
		swap    d1
loc_00BA50:
		add.w   d0,(a1)
		adda.w  #$0004,a1
		dbf     d1,loc_00BA50
		rts
