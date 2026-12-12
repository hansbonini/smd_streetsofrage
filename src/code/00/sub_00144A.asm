; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00144A: 00144A-00145A (confirmed: executed in the CDL runs)

sub_00144A:
		addq.w  #$0002,($FB0E).w
		moveq.l #$09,d0
		jsr     (sub_00A8B8).l
loc_001456:
		move.w  #$0000,d4
