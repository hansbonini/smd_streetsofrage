; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00CAA2: 00CAA2-00CAB4 (confirmed: executed in the CDL runs)

sub_00CAA2:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_00CAB2
		move.b  #$02,$0030(a0)
		jmp     loc_00CBAA(pc)
loc_00CAB2:
		rts
