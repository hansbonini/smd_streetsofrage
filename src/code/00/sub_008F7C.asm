; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_008F7C: 008F7C-008F8A (confirmed: executed in the CDL runs)

sub_008F7C:
		move.w  ($FB06).w,d0
		bne.s   loc_008F96
loc_008F82:
		move.w  #$0004,($FB0A).w
		rts
