; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_073206: 073206-07323E (confirmed: executed in the CDL runs)

sub_073206:
		lea     ($00A04000).l,a2
loc_07320C:
		btst.b  #$07,(a2)
		bne.s   loc_07320C
		move.b  d0,(a2)
		nop
		nop
		nop
		nop
		nop
loc_07321E:
		btst.b  #$07,(a2)
		bne.s   loc_07321E
		move.b  d1,$0001(a2)
		nop
		nop
		nop
		nop
		nop
		rts
loc_073234:
		move.b  $0001(a3),d2
		bclr.l  #$02,d2
		add.b   d2,d0
