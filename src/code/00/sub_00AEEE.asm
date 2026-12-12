; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00AEEE: 00AEEE-00AF36 (confirmed: executed in the CDL runs)

sub_00AEEE:
		move.w  d0,d5
		subq.w  #$0002,d5
		beq.s   loc_00AF34
		lea     $0002(a6),a5
loc_00AEF8:
		move.w  d5,d3
		movea.w a5,a4
		movea.w (a5)+,a0
		move.w  $0014(a0),d4
loc_00AF02:
		movea.w (a5)+,a1
		cmp.w   $0014(a1),d4
		bhi.s   loc_00AF28
		bcs.s   loc_00AF1C
		btst.b  #$07,$0001(a0)
		beq.s   loc_00AF28
		btst.b  #$07,$0001(a1)
		bne.s   loc_00AF28
loc_00AF1C:
		move.w  $0014(a1),d4
		move.w  a1,(a4)
		move.w  a0,-$0002(a5)
		movea.w a1,a0
loc_00AF28:
		subq.w  #$0002,d3
		bne.s   loc_00AF02
		addq.w  #$0002,a4
		movea.w a4,a5
		subq.w  #$0002,d5
		bne.s   loc_00AEF8
loc_00AF34:
		rts
