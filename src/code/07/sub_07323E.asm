; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_07323E: 07323E-07326E (confirmed: executed in the CDL runs)

sub_07323E:
		lea     ($00A04000).l,a2
loc_073244:
		btst.b  #$07,(a2)
		bne.s   loc_073244
		move.b  d0,$0002(a2)
		nop
		nop
		nop
		nop
		nop
loc_073258:
		btst.b  #$07,(a2)
		bne.s   loc_073258
		move.b  d1,$0003(a2)
		nop
		nop
		nop
		nop
		nop
		rts
