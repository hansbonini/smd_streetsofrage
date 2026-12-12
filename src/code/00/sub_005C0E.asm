; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_005C0E: 005C0E-005C1E (confirmed: executed in the CDL runs)

sub_005C0E:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_005C1C
		bset.b  #$00,$0001(a0)
		bra.s   sub_005BF8
loc_005C1C:
		rts
