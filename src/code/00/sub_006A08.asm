; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006A08: 006A08-006A14 (confirmed: executed in the CDL runs)

sub_006A08:
		moveq.l #$14,d7
loc_006A0A:
		jsr     sub_004E6C(pc)
		moveq.l #$BB,d7
		jmp     sub_005976(pc)
