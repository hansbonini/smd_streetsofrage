; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00113C: 00113C-00114A (confirmed: executed in the CDL runs)

sub_00113C:
		jsr     (sub_010576).l
		bne.s   loc_001148
		addq.w  #$0002,($FB0E).w
loc_001148:
		rts
