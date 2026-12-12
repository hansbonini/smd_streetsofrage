; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001788: 001788-001794 (confirmed: executed in the CDL runs)

sub_001788:
		subq.w  #$0001,($F90A).w
		bne.s   loc_001792
		addq.w  #$0002,($F904).w
loc_001792:
		rts
