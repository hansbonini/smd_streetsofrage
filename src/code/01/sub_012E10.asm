; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012E10: 012E10-012E1E (traced: reached by the static sweep)

sub_012E10:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_012E1C
		bset.b  #$01,($FA78).w
loc_012E1C:
		rts
