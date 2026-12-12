; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00835A: 00835A-00836C (confirmed: executed in the CDL runs)

sub_00835A:
		cmpi.w  #$000F,d2
		beq.s   loc_00837C
loc_008360:
		bsr.w   sub_008394
		move.w  d1,(a1)+
		dbf     d2,loc_008360
		bra.s   loc_0082F6
