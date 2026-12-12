; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0739AC: 0739AC-0739B6 (confirmed: executed in the CDL runs)

sub_0739AC:
		btst.b  #$04,$0000(a3)
		bne.w   loc_073A28
