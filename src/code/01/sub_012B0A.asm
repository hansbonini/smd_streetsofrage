; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012B0A: 012B0A-012B30 (confirmed: executed in the CDL runs)

sub_012B0A:
		lea     (data_012B30).l,a1
		lsl.w   #$02,d0
		moveq.l #$00,d1
		move.w  $02(a1,d0.w),d1
		movea.w $00(a1,d0.w),a1
		swap    d0
loc_012B1E:
		cmp.b   (a1),d0
		bne.s   loc_012B24
		rts
loc_012B24:
		adda.w  #$0080,a1
		dbf     d1,loc_012B1E
		tst.w   d1
		rts
