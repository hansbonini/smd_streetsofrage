; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00F286: 00F286-00F2AC (confirmed: executed in the CDL runs)

sub_00F286:
		btst.b  #$00,$0031(a0)
		bne.s   loc_00F29A
		bset.b  #$00,$0052(a0)
		bne.s   loc_00F29A
		jsr     sub_00F544(pc)
loc_00F29A:
		jsr     sub_00E20A(pc)
		cmpi.b  #$02,$0030(a0)
		bne.s   loc_00F2AA
		clr.b   $0052(a0)
loc_00F2AA:
		rts
