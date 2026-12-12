; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0013D6: 0013D6-0013E6 (confirmed: executed in the CDL runs)

sub_0013D6:
		addq.w  #$0002,($FB0E).w
		moveq.l #$08,d0
		jsr     (sub_00A8B8).l
loc_0013E2:
		move.w  #$0000,d4
