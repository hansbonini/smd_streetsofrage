; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_008F8A: 008F8A-008F98 (confirmed: executed in the CDL runs)

sub_008F8A:
		jsr     sub_010576(pc)
		bne.s   loc_008F96
		move.w  #$0004,($FF00).w
loc_008F96:
		rts
