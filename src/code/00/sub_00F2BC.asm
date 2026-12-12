; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00F2BC: 00F2BC-00F2CE (confirmed: executed in the CDL runs)

sub_00F2BC:
		jsr     sub_00DBCC(pc)
		cmpi.b  #$02,$0030(a0)
		bne.s   loc_00F2CC
		clr.b   $0052(a0)
loc_00F2CC:
		rts
