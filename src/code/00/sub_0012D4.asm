; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0012D4: 0012D4-0012E4 (confirmed: executed in the CDL runs)

sub_0012D4:
		addq.w  #$0002,($FB0E).w
		moveq.l #$06,d0
		jsr     (sub_00A8B8).l
loc_0012E0:
		move.w  #$0000,d4
