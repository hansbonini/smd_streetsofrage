; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001360: 001360-001370 (confirmed: executed in the CDL runs)

sub_001360:
		addq.w  #$0002,($FB0E).w
		moveq.l #$07,d0
		jsr     (sub_00A8B8).l
loc_00136C:
		move.w  #$0000,d4
