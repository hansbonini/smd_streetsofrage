; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BA5C: 00BA5C-00BA82 (confirmed: executed in the CDL runs)

sub_00BA5C:
		lea     ($00FF5E00).l,a1
		tst.w   d0
		beq.s   loc_00BA6A
		adda.w  #$0002,a1
loc_00BA6A:
		swap    d0
		lsl.w   #$02,d1
		adda.w  d1,a1
		move.w  #$0000,d1
		swap    d1
loc_00BA76:
		move.w  d0,(a1)
		adda.w  #$0004,a1
		dbf     d1,loc_00BA76
		rts
