; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012604: 012604-01260E (confirmed: executed in the CDL runs)

sub_012604:
		moveq.l #$08,d0
		jsr     (sub_00A5F4).l
		rts
