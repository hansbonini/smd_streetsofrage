; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002516: 002516-00253A (confirmed: executed in the CDL runs)

sub_002516:
		subq.b  #$01,$000D(a0)
		bne.s   loc_002538
		movea.w $004C(a0),a1
		cmpi.b  #$01,$0000(a1)
		bne.s   loc_002530
		bset.b  #$01,$0037(a0)
		bra.s   sub_0024EA
loc_002530:
		bset.b  #$02,$0037(a1)
		bra.s   sub_0024EA
loc_002538:
		rts
