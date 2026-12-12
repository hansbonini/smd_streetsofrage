; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0125FA: 0125FA-012604 (confirmed: executed in the CDL runs)

sub_0125FA:
		moveq.l #$02,d0
		jsr     (sub_00A5F4).l
		rts
