; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00A51C: 00A51C-00A538 (confirmed: executed in the CDL runs)

sub_00A51C:
		bset.b  #$02,$0031(a0)
		bne.s   loc_00A536
		bclr.b  #$02,$0001(a0)
		move.w  #$0004,$0008(a0)
		move.b  #$03,$000A(a0)
loc_00A536:
		rts
